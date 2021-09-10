From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma: #135934 follow-up corrections
Date: Fri, 10 Sep 2021 15:08:08 +0000
Message-ID: <137277.rc706259810@nixpkgs.nixlore.dev>
In-Reply-To: <137277.patch.464043876d67@nixpkgs.nixlore.dev>
References: <137277@nixpkgs.nixlore.dev> <137277.patch.464043876d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137277#discussion_r706259810
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -45,7 +43,7 @@ rustPlatform.buildRustPackage rec {
>    '';
>  
>    postInstall = ''
> -    cp target/release/libquery_engine.so $out/lib/libquery_engine.so.node
> +    cp target/x86_64-unknown-linux-gnu/release/libquery_engine.so $out/lib/libquery_engine.so.node

Also I would need to test but it seems like rust adds a lib folder by default. It contains `lib/libquery_engine.so` maybe that could also be used.
