From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Tue, 21 May 2024 22:33:16 +0000
Message-ID: <143820.rc1609019880@nixpkgs.nixlore.dev>
In-Reply-To: <143820.rc1606117154@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.rc1606117154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1609019880
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -631,6 +631,18 @@ in
>        extraAttrs = {
>          inherit bootstrapTools;
>          shellPackage = prevStage.bash;
> +
> +        jscall = derivation {

I added a comment, but I would rather avoid modifying the source code or modifying the attrnames as this will cause a mass rebuild and makes testing annoying for me.

We can rename it in a next staging cycle if this is a real problem.
