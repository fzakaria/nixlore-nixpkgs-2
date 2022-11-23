From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Adding ability to set image architecture when creating OCI images using DockerTools
Date: Wed, 23 Nov 2022 15:58:32 +0000
Message-ID: <201902.rc1030617725@nixpkgs.nixlore.dev>
In-Reply-To: <201902.rc1027093346@nixpkgs.nixlore.dev>
References: <201902@nixpkgs.nixlore.dev> <201902.rc1027093346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201902#discussion_r1030617725
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -513,6 +513,8 @@ rec {
>        keepContentsDirlinks ? false
>      , # Docker config; e.g. what command to run on the container.
>        config ? null
> +    , # Image architecture, defaultArch will be used if null
> +      arch ? defaultArch

`defaultArch` is an internal `let` binding - a truly internal name. I don't expect such names to be particularly good ones.

`arch` on the other hand would be an exposed name, so it has to fit its domain, which is the OCI spec, which uses `architecture`. The `defaultArch` and `GOARCH` names are irrelevant.

Please change it.
