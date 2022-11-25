From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: docker: switch to pname+version
Date: Fri, 25 Nov 2022 20:33:48 +0000
Message-ID: <188396.rc1032677924@nixpkgs.nixlore.dev>
In-Reply-To: <188396.rc956043876@nixpkgs.nixlore.dev>
References: <188396@nixpkgs.nixlore.dev> <188396.rc956043876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188396#discussion_r1032677924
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

> The VM also doesn't run systemd. So we really need a stripped down docker.

what happens if you don't use the stripped down version? If nothing breaks than this should be acceptable.
