From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix `nginx`-config for Nextcloud 19 and older
Date: Sun, 27 Sep 2020 12:01:42 +0000
Message-ID: <97666.c699626335@nixpkgs.nixlore.dev>
In-Reply-To: <97666@nixpkgs.nixlore.dev>
References: <97666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97666#issuecomment-699626335
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's totally fine, have a nice sunday! :)

Just FYI, to make sure we don't have any further issues I just confirmed that a configuration like this evaluates when having `<nixpkgs>` point to `release-20.03`:
``` nix
# ~/Projects/nixpkgs-backports/nextcloud-vm.nix
{
  vm = { pkgs, ... }: {
    disabledModules = [ "services/web-apps/nextcloud.nix" ];
    imports = [ ~/Projects/nixpkgs/nixos/modules/services/web-apps/nextcloud.nix ];
    nixpkgs.overlays = [
      (self: super: {
        php74 = (import ~/Projects/nixpkgs { }).php74;
      })
    ];
    services.nextcloud = {
      enable = true;
      package = pkgs.nextcloud19;
      hostName = "foobar";
      config.adminpass = "verysafe";
    };
  };
}
```
