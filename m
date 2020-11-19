From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: Mimic upstream install script
Date: Thu, 19 Nov 2020 10:03:02 +0000
Message-ID: <104190.rc526736260@nixpkgs.nixlore.dev>
In-Reply-To: <104190.rc526672491@nixpkgs.nixlore.dev>
References: <104190@nixpkgs.nixlore.dev> <104190.rc526672491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104190#discussion_r526736260
X-GitHub-Login: jlesquembre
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

This change is just about the order, right? It makes more sense to me to keep it as it is. It's the same order we have upstream (https://github.com/clojure/brew-install/blob/53cdbee4790520a159dfc4719717d4696e8531f0/src/main/resources/clojure/install/linux-install.sh#L43-L46), and also because `clj` is just a wrapper around `clojure`
