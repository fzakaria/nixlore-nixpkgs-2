From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tvbrowser: fix, update, build from source, add small test
Date: Mon, 06 Feb 2023 21:52:56 +0000
Message-ID: <210902.rc1097959699@nixpkgs.nixlore.dev>
In-Reply-To: <210902.patch.e2e9dc92d86a@nixpkgs.nixlore.dev>
References: <210902@nixpkgs.nixlore.dev> <210902.patch.e2e9dc92d86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902#discussion_r1097959699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tvbrowser/default.nix b/pkgs/applications/misc/tvbrowser/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  minimalJavaVersion = "11";
> +
> +  newsPlugin = fetchurl {
> +    url = "https://www.tvbrowser.org/data/uploads/1372016422809_543/NewsPlugin.jar";
> +    hash = "sha256-5XoypuMd2AFBE2SJ6EdECuvq6D81HLLuu9UoA9kcKAM=";
> +  };
> +in
> +assert lib.versionAtLeast jdk.version minimalJavaVersion;

This assert is not useful. jdk should be at least that minimal version and if people change it via an overlay, then they need to test that and we cannot consider every possible overlay.
