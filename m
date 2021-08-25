From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Multiple perl packages
Date: Wed, 25 Aug 2021 15:50:16 +0000
Message-ID: <133753.rc695887010@nixpkgs.nixlore.dev>
In-Reply-To: <133753.patch.4f1b50734dc8@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev> <133753.patch.4f1b50734dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753#discussion_r695887010
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -140,6 +170,20 @@ let
>      };
>    };
>  
> +  AlgorithmCheckDigits = buildPerlPackage {

Maybe

```suggestion
  AlgorithmCheckDigits = buildPerModule {
```

 here so we can `buildInputs = [ ProbePerl ];` below?
