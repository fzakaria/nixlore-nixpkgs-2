From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Mon, 12 Jun 2023 23:28:13 +0000
Message-ID: <234615.rc1227337533@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.fb52d5df8669@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.fb52d5df8669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227337533
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -175,6 +175,41 @@ rec {
>             + "\n")
>      + (toINI { inherit mkSectionName mkKeyValue listsAsDuplicateKeys; } sections);
>  
> +  /* Apply a function to a recursive attrset to flatten it and take a additional
> +     function that tells it whether to stop recursing. The function takes a reversed
> +     list of the names and returns a list of flattened name value pairs.

Why not use non-reversed order and then `lib.init` + `lib.last` instead of `head` + `tail`?
