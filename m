From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 29 Jan 2023 14:19:15 +0000
Message-ID: <186484.rc1089975652@nixpkgs.nixlore.dev>
In-Reply-To: <186484.patch.b294a3e2ddfc@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.patch.b294a3e2ddfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1089975652
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -230,6 +230,15 @@ rec {
> [...]
>    };
>  
> +  #
> +  # Serenity
> +  #
> +
> +  i686-serenity = {
> +    config = "i686-pc-serenity";

A case for Serenity needs to be added here too, so that Nixpkgs will expand "i686-serenity" to "i686-pc-serenity" rather than "i686-unknown-serenity":

https://github.com/NixOS/nixpkgs/blob/cc5d7715bc8e2911de3b90b8e1388d81bd72a92c/lib/systems/parse.nix#L477
