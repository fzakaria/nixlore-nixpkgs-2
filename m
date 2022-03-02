From: "shayne" <shayne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.datadog_trace: init at 0.70.0
Date: Wed, 02 Mar 2022 14:54:39 +0000
Message-ID: <162376.rc817770579@nixpkgs.nixlore.dev>
In-Reply-To: <162376.rc816855118@nixpkgs.nixlore.dev>
References: <162376@nixpkgs.nixlore.dev> <162376.rc816855118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162376#discussion_r817770579
X-GitHub-Login: shayne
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

The reason it's not just version and sha is because the url pattern for this extension doesn't conform to convention. 

The pname is "ddtrace" but url to the package is "datadog_trace". The default behavior uses the pname in the url. 

What would you like me to do? I see examples of both methods in other extensions.
