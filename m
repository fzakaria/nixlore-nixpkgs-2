From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] imapsync: 1.727 -> 2.140
Date: Wed, 13 Oct 2021 16:22:14 +0000
Message-ID: <128462.rc728238534@nixpkgs.nixlore.dev>
In-Reply-To: <128462.patch.b0a2c93d826b@nixpkgs.nixlore.dev>
References: <128462@nixpkgs.nixlore.dev> <128462.patch.b0a2c93d826b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128462#discussion_r728238534
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -7397,6 +7397,20 @@ let
> [...]
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/P/PM/PMAKHOLM/Encode-IMAPUTF7-1.05.tar.gz";
> +      sha256 = "1q9pgjckjxz0qfwaqmzm1dh1y09819vi6vf1sglcz0vlqgfha0s7";
> +    };
> +    buildInputs = [ TestNoWarnings ];
> +    meta = {
> +      description = "Modification of UTF-7 encoding for IMAP";
> +      license = lib.licenses.free;

Per https://metacpan.org/release/PMAKHOLM/Encode-IMAPUTF7-1.05/source/README#L14-15 we can use the same licenses as Perl itself:
```suggestion
      license = with lib.licenses; [ artistic1 gpl1Plus ];
```
