From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Fri, 01 Jul 2022 18:56:19 +0000
Message-ID: <179822.rc912193303@nixpkgs.nixlore.dev>
In-Reply-To: <179822.patch.0fa32a823d85@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev> <179822.patch.0fa32a823d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#discussion_r912193303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/102.nix b/pkgs/development/interpreters/spidermonkey/102.nix
> @@ -0,0 +1,129 @@
> [...]
> +  buildInputs = [
> +    readline
> +    zlib
> +  ] ++ lib.optionals (!stdenv.isDarwin) [ icu nspr ];
> +
> +  patches = [
> +    ./adds-Wno-deprecated-declarations-icu.patch
> +  ] ++ lib.optionals stdenv.isDarwin [

If the file does not break linux build, we should always apply it.
