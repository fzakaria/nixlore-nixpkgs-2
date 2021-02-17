From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clojure-lsp: migrate to GraalVM
Date: Wed, 17 Feb 2021 15:11:26 +0000
Message-ID: <111864.rc577691737@nixpkgs.nixlore.dev>
In-Reply-To: <111864.patch.2c3ad4ef9c57@nixpkgs.nixlore.dev>
References: <111864@nixpkgs.nixlore.dev> <111864.patch.2c3ad4ef9c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111864#discussion_r577691737
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -1,31 +1,55 @@
> [...]
> +    install -Dm755 ./clojure-lsp $out/bin/clojure-lsp
> +  '';
> +
> +  # TODO: tests are timing out, needs more investigation
> +  doCheck = false;
> +  checkPhase = ''
> +    ${babashka}/bin/bb ${src}/integration-test/run-all.clj ./clojure-lsp
>    '';

Running those tests manually seems to work, so probably there is some other issue related to the Nix build environment or something.
