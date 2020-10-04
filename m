From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: fix cross, enable ppc64le
Date: Sun, 04 Oct 2020 13:18:55 +0000
Message-ID: <99511.rc499245919@nixpkgs.nixlore.dev>
In-Reply-To: <99511.patch.8c5f66fbdfaa@nixpkgs.nixlore.dev>
References: <99511@nixpkgs.nixlore.dev> <99511.patch.8c5f66fbdfaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99511#discussion_r499245919
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.14.nix b/pkgs/development/compilers/go/1.14.nix
> @@ -25,8 +27,11 @@ let
>      "armv5tel" = "arm";
>      "armv6l" = "arm";
>      "armv7l" = "arm";
> +    "powerpc64le" = "ppc64le";
>    }.${platform.parsed.cpu.name} or (throw "Unsupported system");
>  
> +  targetCC = (if stdenv.hostPlatform == stdenv.targetPlatform
> +              then pkgsHostTarget else pkgsTargetTarget).stdenv.cc;

Please have a look: cc @Ericson2314
