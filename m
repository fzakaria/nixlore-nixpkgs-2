From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix `nginx`-config for Nextcloud 19 and older
Date: Fri, 25 Sep 2020 13:13:54 +0000
Message-ID: <97666.c698920927@nixpkgs.nixlore.dev>
In-Reply-To: <97666@nixpkgs.nixlore.dev>
References: <97666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97666#issuecomment-698920927
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, the `php` package has been refactored and this wasn't part of 20.03.
You should(tm) be able to fix this by adding sth. like this to your NixOS configuration:

``` nix
{
  nixpkgs.overlays = [
    (self: super: {
      php74 = (import /path/to/checkout/of/this/branch {}).php74;
    })
  ];
}
```
