From: "aurecchia" <aurecchia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [manual] Nextcloud alternate webserver reverse-proxy
Date: Sat, 11 Oct 2025 09:54:11 +0000
Message-ID: <243203.c3393124235@nixpkgs.nixlore.dev>
In-Reply-To: <243203@nixpkgs.nixlore.dev>
References: <243203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243203#issuecomment-3393124235
X-GitHub-Login: aurecchia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just leaving a heads-up here, hoping it will be useful for other folks who found this issue while debugging issues with apps in Nextcloud.

The snippets above are not working anymore. Since [bae5e65](https://github.com/NixOS/nixpkgs/commit/bae5e6516269cc804974ef2d5f494d46f7a012c1), the apps installed via the store and via the `extraApps` option live in a new webroot. This is made accessible as `finalPackage`, so the Caddy configuration needs to be changed as follows:

```nix
  services.caddy.virtualHosts."mynextcloud.example.com".extraConfig = ''

    root * ${config.services.nextcloud.finalPackage}

    # ...
  '';
```
