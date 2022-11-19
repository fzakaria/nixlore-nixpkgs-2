From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Adding ability to set image architecture when creating OCI images using DockerTools
Date: Sat, 19 Nov 2022 13:58:22 +0000
Message-ID: <201902.rc1027093346@nixpkgs.nixlore.dev>
In-Reply-To: <201902.patch.3e28f972fc38@nixpkgs.nixlore.dev>
References: <201902@nixpkgs.nixlore.dev> <201902.patch.3e28f972fc38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201902#discussion_r1027093346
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

```suggestion
    , # Image architecture, defaults to the architecture of the `hostPlatform` when unset
      architecture ? defaultArch
```

Please add a test case to `nixos/tests/docker-tools.nix` and update `doc/builders/images/dockertools.section.md`.
