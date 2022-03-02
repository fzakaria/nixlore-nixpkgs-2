From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.datadog_trace: init at 0.70.0
Date: Wed, 02 Mar 2022 07:00:51 +0000
Message-ID: <162376.rc817398904@nixpkgs.nixlore.dev>
In-Reply-To: <162376.rc816855118@nixpkgs.nixlore.dev>
References: <162376@nixpkgs.nixlore.dev> <162376.rc816855118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162376#discussion_r817398904
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
> @@ -0,0 +1,20 @@
> +{ buildPecl, curl, fetchurl, lib, pcre2 }:
> +
> +buildPecl rec {
> +  pname = "ddtrace";
> +  version = "0.70.0";
> +
> +  src = fetchurl {
> +    url = "http://pecl.php.net/get/datadog_trace-${version}.tgz";

@drupol But this isn't true. Just look at #162442. The bot uses https://repology.org/ to find updates. I think someone said in some previous thread that we do prefer the "upstream's preferred release channel", which I would think is the pecl.

So if anything, we could have ditched the `src` attribute all together and just had `version` and `sha256`.
