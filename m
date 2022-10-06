From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: move towards 3.1
Date: Thu, 06 Oct 2022 14:25:42 +0000
Message-ID: <192860.rc989118949@nixpkgs.nixlore.dev>
In-Reply-To: <192860.rc979450449@nixpkgs.nixlore.dev>
References: <192860@nixpkgs.nixlore.dev> <192860.rc979450449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192860#discussion_r989118949
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4855,7 +4855,13 @@ with pkgs;
> [...]
>    };
>  
> -  asciidoctor = callPackage ../tools/typesetting/asciidoctor { };
> +  asciidoctor = callPackage ../tools/typesetting/asciidoctor {
> +    bundlerApp = bundlerApp.override {
> +      # there is no particular reason to pick 3.1 specifically,
> +      # but we don't want to be stuck on the currently-default 2.7:
> +      ruby = ruby_3_1;

I think adding ruby_3 may be less useful than its Python counterpart, since ruby 3 didn't represent a huge breakage and its adoption is doing well; also ruby 2.7 is going EOL on March 2023, so we probably are going remove it for 23.05.
