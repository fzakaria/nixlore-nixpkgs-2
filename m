From: "archite" <archite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules.gitlab-runner: accept space in names
Date: Sun, 08 Jan 2023 09:16:36 +0000
Message-ID: <197286.c1374771796@nixpkgs.nixlore.dev>
In-Reply-To: <197286@nixpkgs.nixlore.dev>
References: <197286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197286#issuecomment-1374771796
X-GitHub-Login: archite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How tested was this? `configPath` should not have `$HOME` quoted since you're quoting it within the `dirname` block. Also, you didn't utilize the same quoting when using `dirname` if `configFile` is set.

```
error: builder for '/nix/store/ijpkddmfhlszvkhdqrpwxm88zhjlhfav-gitlab-runner-configure.drv' failed with exit code 1;
       last 10 log lines:
       > mkdir -p "$(dirname ""$HOME"/.gitlab-runner/config.toml")"
       >                       ^---^ SC2027 (warning): The surrounding quotes actually unquote this. Remove or escape them.
       >                       ^---^ SC2086 (info): Double quote to prevent globbing and word splitting.
       >
       > Did you mean:
       > mkdir -p "$(dirname """$HOME""/.gitlab-runner/config.toml")"
       >
       > For more information:
       >   https://www.shellcheck.net/wiki/SC2027 -- The surrounding quotes actually u...
       >   https://www.shellcheck.net/wiki/SC2086 -- Double quote to prevent globbing ...
       For full logs, run 'nix log /nix/store/ijpkddmfhlszvkhdqrpwxm88zhjlhfav-gitlab-runner-configure.drv'.
error: 1 dependencies of derivation '/nix/store/vnjc2kmsw05dxl5id0iy062z33izs2a5-unit-gitlab-runner.service.drv' failed to build
```
