From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Carla: compatibility issues with NSM (because of double wrapping?)
Date: Sun, 28 Mar 2021 12:30:18 +0000
Message-ID: <117781.c808890401@nixpkgs.nixlore.dev>
In-Reply-To: <117781@nixpkgs.nixlore.dev>
References: <117781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117781#issuecomment-808890401
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora I've opened PR with fix. In mean time you can test if this resolves this problem for you by putting this code into your `configuration.nix`:

```nix
  nixpkgs.overlays = [ (self: super:
    {
      carla = super.carla.overrideAttrs (old: {
        postFixup = old.postFixup + ''
                 sed -i 's/--with-appname="$0"/--with-appname="carla"/g' $out/bin/.carla-wrapped
             '';
      });
    }
  )];
```
