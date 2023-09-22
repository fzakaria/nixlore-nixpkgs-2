From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: 2023.8.3 -> 2023.9.0
Date: Fri, 22 Sep 2023 16:34:08 +0000
Message-ID: <256420.rc1334604356@nixpkgs.nixlore.dev>
In-Reply-To: <256420.rc1333645226@nixpkgs.nixlore.dev>
References: <256420@nixpkgs.nixlore.dev> <256420.rc1333645226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256420#discussion_r1334604356
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -128,6 +89,41 @@ buildNpmPackage' {
> [...]
> +    runHook postCheck
> +  '';
> +
> +  desktopItem = makeDesktopItem {
> +    name = "bitwarden";
> +    exec = "bitwarden %U";
> +    inherit icon;
> +    comment = meta.description;

> If I am opening now a PR than either of us hits a merge conflict and I also want to avoid that.

That's ridiculous. No other PR targetting bitwarden is open right now.

Anyway, I'll move `desktopItem` and `description` out of `buildNpmPackage`.
