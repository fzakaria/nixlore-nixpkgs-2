From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: move towards 3.1
Date: Sun, 25 Sep 2022 20:40:00 +0000
Message-ID: <192860.rc979457778@nixpkgs.nixlore.dev>
In-Reply-To: <192860.rc979450449@nixpkgs.nixlore.dev>
References: <192860@nixpkgs.nixlore.dev> <192860.rc979450449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192860#discussion_r979457778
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

`ruby_3` does not exist yet, and if we want to add it I think we should add it in a separate PR. It is not completely obvious to me that it is desirable, as it introduces the same problem we have with `ruby` right now, i.e. that we don't dare to update it to the newer ruby because it would cause many rebuilds and it's not reasonably easy to test all impacted packages. 

Perhaps explicitly referencing `ruby_3_1` is actually better, perhaps not, but in any case introducing `ruby_3` does not belong in *this* PR IMHO.
