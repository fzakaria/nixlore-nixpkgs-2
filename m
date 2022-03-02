From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.datadog_trace: init at 0.70.0
Date: Wed, 02 Mar 2022 15:00:45 +0000
Message-ID: <162376.rc817776960@nixpkgs.nixlore.dev>
In-Reply-To: <162376.rc816855118@nixpkgs.nixlore.dev>
References: <162376@nixpkgs.nixlore.dev> <162376.rc816855118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162376#discussion_r817776960
X-GitHub-Login: drupol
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

We are having this conversation everyday since I published this PR https://github.com/NixOS/nixpkgs/pull/158098 . I think we should move away from downloading the tarballs from PECL and use Github exclusively.
I know that #162442 has been updated despite the fact that it's not using `fetchFromGitHub`, but there are many other packages that are not.
