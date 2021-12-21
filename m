From: "curbengh" <curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddy 2: custom plugins support
Date: Tue, 21 Dec 2021 11:02:27 +0000
Message-ID: <89268.c998684289@nixpkgs.nixlore.dev>
In-Reply-To: <89268@nixpkgs.nixlore.dev>
References: <89268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89268#issuecomment-998684289
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this can already be achieved with existing `services.caddy.package`.

`configuration.nix`
``` nix
  services.caddy = {
    package = (pkgs.callPackage ./custom-caddy.nix {
      plugins = [ "github.com/tarent/loginsrv/caddy" ];
      vendorSha256 = "xxx";
    });
  };
```

`custom-caddy.nix` would be similar to the example package file given in https://github.com/NixOS/nixpkgs/issues/89268#issuecomment-636529668.
