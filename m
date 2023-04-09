From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Drop support for useDune2
Date: Sun, 09 Apr 2023 18:04:02 +0000
Message-ID: <225044.rc1161321476@nixpkgs.nixlore.dev>
In-Reply-To: <225044@nixpkgs.nixlore.dev>
References: <225044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225044#discussion_r1161321476
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_15.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_15.nix
> @@ -9,7 +9,7 @@
>  , ...}@args:
>  
>  buildDunePackage (args // {
> -  useDune2 = true;
> +  duneVersion = "2";

This cause failure because args defined `duneVersion` and the resulting set contained the two (`useDune2` and `duneVersion`). `duneVersion` is read first so it was un-noticed. With this change we get two definition of `duneVersion` and the value is always overwritten. RETEX: when using this pattern to provide default argument write: { default } // args.

With the requested change we remove the double `duneVersion` so changing might be un-needed.
