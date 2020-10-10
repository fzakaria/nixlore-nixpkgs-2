From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Sat, 10 Oct 2020 14:28:37 +0000
Message-ID: <98299.rc502796315@nixpkgs.nixlore.dev>
In-Reply-To: <98299.patch.7787fd2413c9@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.patch.7787fd2413c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r502796315
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -49,9 +51,13 @@ assert withImportd ->
>    ( curl.dev != null && zlib != null && xz != null && libgcrypt != null
>    && gnutar != null && gnupg != null);
>  
> +# Homed needs cryptsetup
> +assert withHomed -> ( withCryptsetup != false );

```suggestion
assert withHomed -> withCryptsetup;
```
`x : x != false` is the identity function for booleans :).
