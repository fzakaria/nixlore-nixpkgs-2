From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: docker: switch to pname+version
Date: Tue, 22 Nov 2022 17:12:21 +0000
Message-ID: <188396.rc1029620861@nixpkgs.nixlore.dev>
In-Reply-To: <188396.rc956043876@nixpkgs.nixlore.dev>
References: <188396@nixpkgs.nixlore.dev> <188396.rc956043876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188396#discussion_r1029620861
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

There is also no way to override the derivation correctly, because although `moby` is added as a field to the `docker` derivation attrs, the original definition is spliced into the build script with `${moby}` instead of it using `$moby`. So there's no way to `pkgs.docker.overrideAttrs { ... }` :confused:
