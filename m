From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tvnamer: fix building on all platforms
Date: Tue, 14 Feb 2023 09:59:43 +0000
Message-ID: <215749.rc1105561745@nixpkgs.nixlore.dev>
In-Reply-To: <215749.rc1103453438@nixpkgs.nixlore.dev>
References: <215749@nixpkgs.nixlore.dev> <215749.rc1103453438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215749#discussion_r1105561745
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tvnamer/default.nix b/pkgs/tools/misc/tvnamer/default.nix
> @@ -14,6 +15,10 @@ let
>            sha256 = "sha256-gTAjJpaGBF+OAeIonMHn6a5asi3dHihJqQk6s6tycOs=";
>          };
>  
> +        nativeBuildInputs = with python3Packages; [

I couldn't use `super` here, as it's super coming from `overridePythonAttrs`. I did a bit of renaming, hope it's better now.
