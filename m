From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-compose2: init at 2.0.1
Date: Tue, 12 Oct 2021 19:50:28 +0000
Message-ID: <141366.rc727443441@nixpkgs.nixlore.dev>
In-Reply-To: <141366.rc727376291@nixpkgs.nixlore.dev>
References: <141366@nixpkgs.nixlore.dev> <141366.rc727376291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141366#discussion_r727443441
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -117,6 +117,9 @@ rec {
>          ++ optional (lvm2 == null) "exclude_graphdriver_devicemapper"
>          ++ optional (libseccomp != null) "seccomp";
>      });
> +
> +    plugins = optionals (buildxSupport) [ docker-buildx ] ++ optionals (composeSupport) [ docker-compose2 ];

Will be better if I format the whole file in a different commit right?
