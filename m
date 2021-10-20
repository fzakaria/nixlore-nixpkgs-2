From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: add passthru.updateScript
Date: Wed, 20 Oct 2021 08:42:41 +0000
Message-ID: <142266.rc732545629@nixpkgs.nixlore.dev>
In-Reply-To: <142266.patch.f661c6b18b39@nixpkgs.nixlore.dev>
References: <142266@nixpkgs.nixlore.dev> <142266.patch.f661c6b18b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142266#discussion_r732545629
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
> @@ -48,12 +48,26 @@ stdenv.mkDerivation rec {
> [...]
>    installCheckPhase = ''
>      CLJ_CONFIG=$TMPDIR CLJ_CACHE=$TMPDIR/.clj_cache $out/bin/clojure \
>        -Spath \
>        -Sverbose \
>        -Scp $out/libexec/clojure-tools-${version}.jar
>    '';
> +
> +  passthru.updateScript = writeScript "update-babashka" ''

update-babashka -> update-clojure
