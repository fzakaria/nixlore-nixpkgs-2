From: "Galagora" <Galagora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidStudioPackages.beta: 4.0.0.16 -> 4.1.0.14
Date: Tue, 21 Jul 2020 15:45:00 +0000
Message-ID: <93558.rc458199683@nixpkgs.nixlore.dev>
In-Reply-To: <93558.rc457994243@nixpkgs.nixlore.dev>
References: <93558@nixpkgs.nixlore.dev> <93558.rc457994243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93558#discussion_r458199683
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
> @@ -198,8 +198,11 @@ in runCommand
> [...]
>        platforms = [ "x86_64-linux" ];
> -      maintainers = with maintainers; ([ ]
> -       ++ optional (channel == "stable") primeos);
> +      maintainers = with maintainers; {
> +        stable = [ primeos ];
> +        beta = [ galagora ];
> +        canary = [ ];
> +      }."${channel}";

Fixed.
