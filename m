From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Tue, 18 Oct 2022 22:17:00 +0000
Message-ID: <196290.rc998761502@nixpkgs.nixlore.dev>
In-Reply-To: <196290.patch.67929885e809@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev> <196290.patch.67929885e809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r998761502
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -56,13 +56,13 @@
> [...]
> +  version = "7.0";
>  
>    # don't fetch releases from the GitHub mirror, they are broken
>    src = fetchgit {
>      url = "git://git.ardour.org/ardour/ardour.git";
>      rev = version;
> -    sha256 = "0vlcbd70y0an881zv87kc3akmaiz4w7whsy3yaiiqqjww35jg1mm";
> +    sha256 = "CCwkXRNiVnrlxUn3QEt2e/w9aGdzZJ306O9/1ERj7/c=";

Using a bare base64 hash is somewhat unusual, considering you're not getting it from upstream or something.

There's two ways we specify hashes in Nixpkgs:
1. `sha256 = "<base32>"`, which you've seen in the v6 derivation (you can convert to base32 with `nix-hash`)
2. `hash = "sha256-<base 64>"`, which is more generic.

There's really not a consensus as to what should be used yet (see https://github.com/NixOS/rfcs/pull/131), so really you can just pick which one to use here. I do know there are some maintainers encouraging migration even now, so maybe that'll help you decide? *shrugs*

Or maybe you just want to keep in-line with the v6 derivation, which is completely fine too.
