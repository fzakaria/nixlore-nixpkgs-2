From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: Mimic upstream install script
Date: Thu, 19 Nov 2020 13:10:06 +0000
Message-ID: <104190.rc526867508@nixpkgs.nixlore.dev>
In-Reply-To: <104190.rc526672491@nixpkgs.nixlore.dev>
References: <104190@nixpkgs.nixlore.dev> <104190.rc526672491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104190#discussion_r526867508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
> @@ -14,22 +14,30 @@ stdenv.mkDerivation rec {
> [...]
> +      install -Dm755 clojure "$bin_dir/clojure"
> +      install -Dm755 clj "$bin_dir/clj"
>  
> -      install -Dt $out/bin clj clojure
> -      wrapProgram $out/bin/clj --prefix PATH : $out/bin:${binPath}
> -      wrapProgram $out/bin/clojure --prefix PATH : $out/bin:${binPath}
> +      wrapProgram $bin_dir/clojure --prefix PATH : $out/bin:${binPath}
> +      wrapProgram $bin_dir/clj --prefix PATH : $out/bin:${binPath}

Just wanted to minimize diff but probably okay either way.
