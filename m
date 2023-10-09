From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustplayer: init at unstable-2022-12-29
Date: Mon, 09 Oct 2023 07:15:42 +0000
Message-ID: <204763.rc1349930827@nixpkgs.nixlore.dev>
In-Reply-To: <204763@nixpkgs.nixlore.dev>
References: <204763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204763#discussion_r1349930827
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rustplayer/default.nix b/pkgs/applications/audio/rustplayer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Kingtous";
> +    repo = "RustPlayer";
> +    rev = "v${version}";
> +    sha256 = "sha256-zDkDF/aopmWhK4CLqAC4n1qLLhX3EyXr/MfpUIRYh98=";
> +  };
> +  LIBCLANG_PATH = "${llvmPackages_latest.libclang.lib}/lib";

Try to use rustPlatform.bindgenHook?
