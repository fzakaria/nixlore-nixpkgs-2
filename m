From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add toShellVars
Date: Wed, 27 Apr 2022 11:58:40 +0000
Message-ID: <170583.rc859705793@nixpkgs.nixlore.dev>
In-Reply-To: <170583.patch.535997fa52e1@nixpkgs.nixlore.dev>
References: <170583@nixpkgs.nixlore.dev> <170583.patch.535997fa52e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583#discussion_r859705793
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -324,6 +325,53 @@ rec {
> [...]
> +     Type: attrsOf (string | listOf string | attrsOf string) -> string
> +
> +     Example:
> +       let
> +         foo = "value";
> +         bar = "value";
> +       in ''
> +         ${lib.mkShellVars { inherit foo bar; }}

`mk`* is generally for functions that construct values, rather than translate values.

```suggestion
         ${lib.toShellVars { inherit foo bar; }}
```

This is in line with `toGNUCommandLine`, `toPretty` and `toString`.
