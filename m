From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: docker: switch to pname+version
Date: Wed, 23 Nov 2022 07:35:08 +0000
Message-ID: <188396.rc1030106559@nixpkgs.nixlore.dev>
In-Reply-To: <188396.rc956043876@nixpkgs.nixlore.dev>
References: <188396@nixpkgs.nixlore.dev> <188396.rc956043876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188396#discussion_r1030106559
X-GitHub-Login: exFalso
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

> If docker does not work if you don't use btrfs and your kernel has no support for it but it was compiled with it, thats sad.

Not sure I follow. We have a kernel with minimal options, meaning it doesn't have btrfs or lvm2 support compiled in. The VM also doesn't run systemd. So we really need a stripped down docker.

> Should be fixed with https://github.com/NixOS/nixpkgs/pull/202437

Thank you!
