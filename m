From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add derivation to generate bespoke minimal JRE's
Date: Tue, 03 Nov 2020 16:12:35 +0000
Message-ID: <98383.rc516785637@nixpkgs.nixlore.dev>
In-Reply-To: <98383.patch.d4efa08b536d@nixpkgs.nixlore.dev>
References: <98383@nixpkgs.nixlore.dev> <98383.patch.d4efa08b536d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98383#discussion_r516785637
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/jre.nix b/pkgs/development/compilers/openjdk/jre.nix
> @@ -0,0 +1,19 @@
> [...]
> +, runCommand
> +, patchelf
> +, lib
> +, modules ? [ "java.base" ]
> +}:
> +
> +let
> +  jre = runCommand "${jdk.name}-jre" rec {

```suggestion
  jre = runCommand "${jdk.name}-jre" {
```

unused, confusing
