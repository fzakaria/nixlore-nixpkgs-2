From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: move towards 3.1
Date: Sun, 02 Oct 2022 08:51:37 +0000
Message-ID: <192860.rc985204016@nixpkgs.nixlore.dev>
In-Reply-To: <192860.rc979450449@nixpkgs.nixlore.dev>
References: <192860@nixpkgs.nixlore.dev> <192860.rc979450449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192860#discussion_r985204016
X-GitHub-Login: raboof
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

> > if we want to add it I think we should add it in a separate PR
> 
> Thats not really a problem, we can do it in this one with no problems.

I know I can, but I didn't want to, since I think this is a decision that the ruby ecosytem maintainers (like @marsam, @vrthra, @manveru) should be involved in - I didn't want to make that change without their input.
