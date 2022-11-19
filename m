From: "ck3mp3r" <ck3mp3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Adding ability to set image architecture when creating OCI images using DockerTools
Date: Sat, 19 Nov 2022 15:36:41 +0000
Message-ID: <201902.rc1027106760@nixpkgs.nixlore.dev>
In-Reply-To: <201902.rc1027093346@nixpkgs.nixlore.dev>
References: <201902@nixpkgs.nixlore.dev> <201902.rc1027093346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201902#discussion_r1027106760
X-GitHub-Login: ck3mp3r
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

I just literally copied the approach that was used here: https://github.com/NixOS/nixpkgs/blob/97f6e8b3e63837ebd54e5401c1be2a3ba4d44638/pkgs/build-support/docker/default.nix#L103 hence wanting to keep the same variable names.

I'll add the tests now.
