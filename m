From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix `nginx`-config for Nextcloud 19 and older
Date: Fri, 11 Sep 2020 13:46:00 +0000
Message-ID: <97666.c691104753@nixpkgs.nixlore.dev>
In-Reply-To: <97666@nixpkgs.nixlore.dev>
References: <97666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97666#issuecomment-691104753
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I replaced `package = pkgs.nextcloud18` with

```
    package =
      let
        url = "https://github.com/nixos/nixpkgs/archive/8d8871c565373a46792fc0e4d3976a3c2ac58c18.tar.gz";
        p = import (builtins.fetchTarball url) {};
      in p.nextcloud18
```

in my configuration for my server, and it works. Not sure whether this is a sufficient test, tho.
