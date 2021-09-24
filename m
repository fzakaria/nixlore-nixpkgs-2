From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] runescape: init at 2.2.9
Date: Fri, 24 Sep 2021 08:05:09 +0000
Message-ID: <139193.rc715403009@nixpkgs.nixlore.dev>
In-Reply-To: <139193.patch.c3a65628794a@nixpkgs.nixlore.dev>
References: <139193@nixpkgs.nixlore.dev> <139193.patch.c3a65628794a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139193#discussion_r715403009
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runescape3/default.nix b/pkgs/games/runescape3/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://content.runescape.com/downloads/ubuntu/pool/non-free/r/${pname}/${pname}_${version}_amd64.deb";
> +    sha256 = "0r5v1pwh0aas31b1d3pkrc8lqmqz9b4fml2b4kxmg5xzp677h271";
> +  };
> +
> +  runescape = stdenv.mkDerivation {
> +    name = pname;

Maybe it would be cleaner to move `pname` and `version` directly here.
```diff
-    name = pname;
+    pname = "runescape-launcher";
+    version = "2.2.9";
```

Doing this will result in name = pname + version.
