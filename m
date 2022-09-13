From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: wrangler2
Date: Tue, 13 Sep 2022 13:01:46 +0000
Message-ID: <176233.c1245381738@nixpkgs.nixlore.dev>
In-Reply-To: <176233@nixpkgs.nixlore.dev>
References: <176233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176233#issuecomment-1245381738
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, got a working workaround w/ the help of @lilyinstarlight by adding an override:

```nix
  wrangler = prev.wrangler.override {
    dontNpmInstall = true;
    nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
    postInstall = ''
      makeWrapper "$out/lib/node_modules/wrangler/bin/wrangler.js" "$out/bin/wrangler" \
        --inherit-argv0
    '';
  };
```
