From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Sat, 15 May 2021 21:29:22 +0000
Message-ID: <119638.c841728209@nixpkgs.nixlore.dev>
In-Reply-To: <119638@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#issuecomment-841728209
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to find out the cause for this issue, @Ma27.

After a lot of looking, it turns out that it is a bug in the maps app ( https://github.com/nextcloud/maps/issues/541 ) if you are working with SQLLite (my tests I've been using Postgres.)

This vm.nix works for me: (only change is the bumped version of maps). 
```nix
{
  nextcloud = { lib, pkgs, config, ... }: {
    networking.firewall.allowedTCPPorts = [ 80 ];
    services.nextcloud = {
      enable = true;
      hostName = "nextcloud";
      config.adminpass = "foobar";
      datadir = "/var/lib/nextcloud";
      extraApps.maps = pkgs.fetchNextcloudApp rec {
        name = "maps";
        version = "0.1.9-8-nightly";
        url = "https://github.com/nextcloud/maps/releases/download/v${version}/maps-${version}.tar.gz";
        sha256 = "sha256-3uLg1rvSDcgQgUvqhNsu1v08+72jIzvyo20ckyBWJ6w=";
      };
    };
  };
}
```
You should still enable the app through the UI.


Thank you for the code review, I'll try to address the concerns you raised.
