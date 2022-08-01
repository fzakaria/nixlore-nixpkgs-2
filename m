From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Mon, 01 Aug 2022 20:50:30 +0000
Message-ID: <179822.rc934909576@nixpkgs.nixlore.dev>
In-Reply-To: <179822.patch.78c990c41186@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev> <179822.patch.78c990c41186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#discussion_r934909576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
> @@ -0,0 +1,184 @@
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    xcbuild
> +    libobjc
> +    libiconv
> +  ];
> +
> +  buildInputs = [
> +    (if lib.versionOlder version "91" then icu67 else icu)

Please use the style already used in patches.
