From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: enable aarch64-darwin build
Date: Sun, 23 May 2021 19:23:32 +0000
Message-ID: <124174.rc637590218@nixpkgs.nixlore.dev>
In-Reply-To: <124174.patch.459fbe19317b@nixpkgs.nixlore.dev>
References: <124174@nixpkgs.nixlore.dev> <124174.patch.459fbe19317b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124174#discussion_r637590218
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -55,7 +55,7 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://www.nushell.sh/";
>      license = licenses.mit;
>      maintainers = with maintainers; [ Br1ght0ne johntitor marsam ];
> -    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" ];
> +    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];

I think we can just drop `platforms` here because it should build on all. In this case it defaults to `rustc.meta.platforms`.
