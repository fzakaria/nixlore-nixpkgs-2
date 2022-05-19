From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk17: 17.0.1 -> 17.0.3 (darwin)
Date: Thu, 19 May 2022 17:52:08 +0000
Message-ID: <171269.rc877365548@nixpkgs.nixlore.dev>
In-Reply-To: <171269.patch.667e13c61935@nixpkgs.nixlore.dev>
References: <171269@nixpkgs.nixlore.dev> <171269.patch.667e13c61935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171269#discussion_r877365548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/darwin/17.nix b/pkgs/development/compilers/openjdk/darwin/17.nix
> @@ -68,14 +69,13 @@ let
>      # fixupPhase is moving the man to share/man which breaks it because it's a
>      # relative symlink.
>      postFixup = ''
> -      ln -nsf ../zulu-${lib.versions.major version}.jdk/Contents/Home/man $out/share/man
> +      ln -nsf ../zulu-${
> +        lib.versions.major version
> +      }.jdk/Contents/Home/man $out/share/man

```suggestion
      ln -nsf ../zulu-${lib.versions.major version}.jdk/Contents/Home/man $out/share/man
```
