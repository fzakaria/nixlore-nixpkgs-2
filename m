From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Tue, 04 Aug 2026 20:15:05 +0000
Message-ID: <225601.rc3715852889@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3715852889
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
> [...]
> +        configPath:
> +        pkgs.runCommand "check-i2pd.conf" { }
> +          # sh
> +          ''
> +            set -euo pipefail
> +
> +            echo Checking ${configPath}
> +            ${lib.getExe cfg.package} --loglevel=error --datadir=/build --conf=${configPath} 2>&1 \

I'm a bit spooked by spinning up the daemon and just assuming the nix sandbox is saving you here. If someone outside turned the sandbox off for whatever reason, I reckon this would actually open a port in the main networking namespace for a brief moment without any of the systemd hardening present.

I've been trying to think of solutions to this, but there doesn't seem to be any easily available ones without downsides. Here are the thing's that came to mind:

1. AFAIK, there is no good way to tell from within the nix language whether the sandbox is enabled or not. You would have to try to infer it via some sidechannel, like which network interfaces are available.

2. I'm not sure there's any good guarantee that the user running the build has privileges to create private networking namespaces themself using `unshare --net`. This is easy to test for though, but is only really needed when the nix sandbox is disabled. If it fails 99% of the time, then the check is basically worthless even if a fraction of the remaining 1% are unsandboxed builds. You wouldn't be able to run without `unshare --net` without solving the previous point.

3. Alternatively to `unshare --net`, it *is* possible to restrict all network traffic as an unprivileged user by invoking the process with seccomp filters blocking all network-related syscalls. Seems tedious unless there's some readily available tool that lets you disable this group of syscalls with a single flag. I'm not aware of any such tool atm, but I haven't really looked either.

4. It should also be possible to use the QEMU infra from the nixos testing framework to spin up the daemon inside a virtual machine, but that seems like an awful lot of unnecessary work just to validate a config file.

Honestly, it might be better to just skip this test altogether for now, and maybe consider asking upstream for a config validation tool.
