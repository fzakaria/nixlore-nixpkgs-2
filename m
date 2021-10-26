From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stevenblack-blocklist: 3.8.2 -> 3.9.7
Date: Tue, 26 Oct 2021 06:47:26 +0000
Message-ID: <140307.c951612438@nixpkgs.nixlore.dev>
In-Reply-To: <140307@nixpkgs.nixlore.dev>
References: <140307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140307#issuecomment-951612438
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

I use it in combination with Unbound.

I create a blocklist that can be understood by Unbound and import it into
the conf.

{ stdenv, fetchFromGitHub, gawk, ... }:

stdenv.mkDerivation rec {
  pname = "unbound-dns-blocklist";
  version = "3.9.12";

  src = ( (
    fetchFromGitHub {
      owner = "StevenBlack";
      repo = "hosts";
      rev = version;
      sha256 = "0ifdyvm9ii6miy42cs2ad63k1gmnqwj3vq3f0h9s3wzi16m9cxmg";
    }
  ) + "/hosts" );

  phases = [ "installPhase" ];

  installPhase = ''
    ${gawk}/bin/awk '$1 == "0.0.0.0" { print "local-zone: \""$2"\"
always_refuse"  }' $src >  $out
  '';
}

    services.unbound = {
      enable = true;
      resolveLocalQueries = false;
      settings = {
        server = {
          [...]
          include = "${unbound-dns-blocklist}";
        };
      };
    };

Le mar. 26 oct. 2021 à 06:46, asdfasdf ***@***.***> a écrit :

> Hey, how do you use this? It's doesn't add files in the "FHS" hiearachy so
> wonder if you add a manual step? something like networking.hostFiles = [
> "${pkgs.sb-b}/hosts" ] ?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/140307#issuecomment-951554569>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFUDZ27BDXDI3UDSTP5B5LUIYXA5ANCNFSM5FGVFJGQ>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
>
