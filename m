From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: docker: switch to pname+version
Date: Tue, 22 Nov 2022 22:14:25 +0000
Message-ID: <188396.rc1029869673@nixpkgs.nixlore.dev>
In-Reply-To: <188396.rc956043876@nixpkgs.nixlore.dev>
References: <188396@nixpkgs.nixlore.dev> <188396.rc956043876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188396#discussion_r1029869673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -128,25 +132,17 @@ rec {
> [...]
>        '';
>  
> -      DOCKER_BUILDTAGS = []
> -        ++ optional (systemd != null) [ "journald" ]
> -        ++ optional (btrfs-progs == null) "exclude_graphdriver_btrfs"
> -        ++ optional (lvm2 == null) "exclude_graphdriver_devicemapper"
> -        ++ optional (libseccomp != null) "seccomp";
> +      DOCKER_BUILDTAGS = [ "journald" "seccomp" ];

> why was this removed?

because at the time it was not obvious to me how this should work and overriding packages to null is an anti pattern.

> We use this in a highly restricted VM with minimal kernel options

If docker does not work if you don't use btrfs and your kernel has no support for it but it was compiled with it, thats sad.

> There is also no way to override the derivation correctly, because although `moby` is added as a field to the `docker` derivation attrs, the original definition is spliced into the build script with `${moby}` instead of it using `$moby`.

Thats not the problem, the package are hidden in a let in which you can't change with overrides or overlays.

Should be fixed with #202437
