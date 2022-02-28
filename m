From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/writeTextFile: fix for names with spaces
Date: Mon, 28 Feb 2022 18:57:18 +0000
Message-ID: <162246.rc816166726@nixpkgs.nixlore.dev>
In-Reply-To: <162246.rc816158269@nixpkgs.nixlore.dev>
References: <162246@nixpkgs.nixlore.dev> <162246.rc816158269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162246#discussion_r816166726
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -121,7 +121,7 @@ rec {
>          allowSubstitutes = false;
>        }
>        ''
> -        target=$out${destination}
> +        target="$out${destination}"

If it was just bash, there'd be no need for quotes either: interpolations in variable assignments are not subject to further expansion. (The rule of thumb is that you should `"$quote" "${every}" "$((bloody))" "$(expansion)"` wherever bash expects multiple strings (commands, arrays, ...), but variable assignments expect a single string)
