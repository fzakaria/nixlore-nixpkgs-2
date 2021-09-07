From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.32.3 -> 0.33
Date: Tue, 07 Sep 2021 02:43:13 +0000
Message-ID: <136917.rc703138215@nixpkgs.nixlore.dev>
In-Reply-To: <136917.rc703127096@nixpkgs.nixlore.dev>
References: <136917@nixpkgs.nixlore.dev> <136917.rc703127096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136917#discussion_r703138215
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>      gnupg                     # undefined dependencies
>      xapian gmime talloc zlib  # dependencies described in INSTALL
>      perl
> -    pythonPackages.python
> +    (pythonPackages.python.withPackages (ps: [ps.setuptools ps.cffi]))

I’ll double check. I’ve been using a 0.33 RC, and I noticed an error somewhere that was resolved by this change but I don’t recall where it was (eg on the `notmuch` package, or the associated Python module?). I might not get keyboard time until Wednesday, so if anyone has a chance to check, we can fix this if it needs fixing.
