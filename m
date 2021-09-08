From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.32.3 -> 0.33
Date: Wed, 08 Sep 2021 14:56:41 +0000
Message-ID: <136917.rc704502838@nixpkgs.nixlore.dev>
In-Reply-To: <136917.rc703127096@nixpkgs.nixlore.dev>
References: <136917@nixpkgs.nixlore.dev> <136917.rc703127096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136917#discussion_r704502838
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

I've changed it to add `pythonPackages.cffi` to `nativeBuildInputs` which seems to address the error I saw before.
