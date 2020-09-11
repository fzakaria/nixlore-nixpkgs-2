From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix `nginx`-config for Nextcloud 19 and older
Date: Fri, 11 Sep 2020 15:18:03 +0000
Message-ID: <97666.c691156858@nixpkgs.nixlore.dev>
In-Reply-To: <97666@nixpkgs.nixlore.dev>
References: <97666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97666#issuecomment-691156858
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A temporary solution would be a local checkout of this branch and then you could do something like this:
``` nix
{
  # Import module from this branch
  imports = [ /path/to/local/checkout/nixos/modules/services/web-apps/nextcloud.nix ];
  # Disable default Nextcloud module from your `<nixpkgs>`
  disabledModules = [ "services/web-apps/nextcloud.nix" ];
}
```
