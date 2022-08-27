From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Sat, 27 Aug 2022 17:52:03 +0000
Message-ID: <188273.rc956607441@nixpkgs.nixlore.dev>
In-Reply-To: <188273@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#discussion_r956607441
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -168,6 +168,8 @@ Use `configure.packages` instead.
>  
>  - The `diamond` package has been update from 0.8.36 to 2.0.15. See the [upstream release notes](https://github.com/bbuchfink/diamond/releases) for more details.
>  
> +- `services.klipper` will now use `/var/lib/klipper` as its default configuration folder, and will populate `/var/lib/klipper/gcodes` for gcode storage.
> +

IMO, this needs to be rewritten to mention `stateVersion`, otherwise it's hard to grep for. Here's an example of a good one from 22.05's manual:
```
- For new installations `virtualisation.oci-containers.backend` is now set to `podman` by default.
  If you still want to use Docker on systems where `system.stateVersion` is set to to `"22.05"` set `virtualisation.oci-containers.backend = "docker";`.Old systems with older `stateVersion`s stay with "docker".
```
