From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccache doesn't work for linux kernel
Date: Thu, 20 Jan 2022 13:57:43 +0000
Message-ID: <153343.c1017528933@nixpkgs.nixlore.dev>
In-Reply-To: <153343@nixpkgs.nixlore.dev>
References: <153343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153343#issuecomment-1017528933
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
      nixpkgs.overlays = [
        (self: super: {
          linuxPackages_latest.kernel = super.linuxPackages_latest.kernel.override {
            stdenv = self.ccacheStdenv;
          };
        })
      ];
```

?

you probably also need

> ```nix
> nix.sandboxPaths = [ (toString config.programs.ccache.cacheDir) ];
> ```

then you can

```
sudo watch ccache --dir /nix/var/cache/ccache --show-stats
```

(not sure about the cache path)
