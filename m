From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Thu, 30 Jun 2022 21:46:42 +0000
Message-ID: <178813.rc911468396@nixpkgs.nixlore.dev>
In-Reply-To: <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev> <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#discussion_r911468396
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +let
> +  inherit (stdenv.hostPlatform) system;
> +  pname = "jprofiler";
> +
> +  # 11.1.4 is the last version which can be unpacked by undmg
> +  # See: https://github.com/matthewbauer/undmg/issues/9
> +  version = if stdenv.isLinux then "13.0.2" else "11.1.4";

I haven't seen platform-dependent versions anywhere in Nixpkgs, especially major bumps. @SuperSandro2000 can we allow this?
