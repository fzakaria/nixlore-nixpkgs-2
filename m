From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sun, 19 Oct 2025 14:42:47 +0000
Message-ID: <158513.rc2443345049@nixpkgs.nixlore.dev>
In-Reply-To: <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2443345049
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -14,6 +14,7 @@ let
>        nullOr (oneOf [
>          bool
>          str
> +        (listOf str)

I assume this was added for `badwords`. We should convert `badwords` to a string instead, and reserve lists in the PAM module settings type.

The reason is that lists are a natural way to represent a key having multiple values. Without them, it would be more difficult to support a PAM module that requires the same key twice. I don't know of one off hand, but imagine a module with parameters of a form like `allow=alice allow=bob`. We would like to be able to encode that with `{ allow = [ "alice" "bob" ]; }`.
