From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_harfbuzz:_2.6.7_=E2=86=92_2.7.1?=
Date: Sun, 23 Aug 2020 19:13:36 +0000
Message-ID: <96105.rc475254422@nixpkgs.nixlore.dev>
In-Reply-To: <96105.patch.820b5f1c2abe@nixpkgs.nixlore.dev>
References: <96105@nixpkgs.nixlore.dev> <96105.patch.820b5f1c2abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96105#discussion_r475254422
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -33,19 +38,23 @@ stdenv.mkDerivation {
> [...]
> +    (boolMesonFlag "graphite" withGraphite2)
> +    (boolMesonFlag "icu" withIcu)
> +    (boolMesonFlag "coretext" withCoreText)
> +    (boolMesonFlag "gobject" true)
> +    (boolMesonFlag "introspection" true)
> +    (boolMesonFlag "tests" true)
> +    # TODO build docs with gtk-docs without it trying to access the network
> +    (boolMesonFlag "docs" false)

That would require `gtk-doc` and `docbook-xsl-nons` dependencies. Also add `devdoc` to `outputs`.
