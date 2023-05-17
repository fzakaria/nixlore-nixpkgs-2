From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida-tools: init at 12.1.2
Date: Wed, 17 May 2023 04:44:57 +0000
Message-ID: <231229.rc1195924525@nixpkgs.nixlore.dev>
In-Reply-To: <231229.rc1195070897@nixpkgs.nixlore.dev>
References: <231229@nixpkgs.nixlore.dev> <231229.rc1195070897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231229#discussion_r1195924525
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pkgs,
> +  typing-extensions,
> +}: let
> +  pname = "frida-python";
> +  version = "16.0.19";
> +  namePypi = "frida";
> +
> +  devkit = fetchurl {

I couldn't figure out how to access it from the `postPatch` when it was in `passthru`, so I still define it in the `let`, and then use it in `postPatch` and pass it thru passthru too.
