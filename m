From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.4.2 -> 4.4.3
Date: Mon, 09 Oct 2023 03:55:36 +0000
Message-ID: <259899.rc1349844759@nixpkgs.nixlore.dev>
In-Reply-To: <259899.rc1349842650@nixpkgs.nixlore.dev>
References: <259899@nixpkgs.nixlore.dev> <259899.rc1349842650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259899#discussion_r1349844759
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/default.nix
> @@ -56,36 +53,34 @@ buildNpmPackage rec {
> [...]
>      changelog = "https://github.com/SpacingBat3/WebCord/releases/tag/v${version}";
> -    license = licenses.mit;
> +    license = lib.licenses.mit;
>      mainProgram = "webcord";
> -    maintainers = with maintainers; [ huantian ];
> -    platforms = platforms.linux;
> +    maintainers = with lib.maintainers; [ huantian ];
> +    platforms = lib.platforms.linux;

I don't have a link at hand but I *think* there was an issue regarding the `with lib;` usage here in nixpkgs.
