From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between lua and luajit while using `makeNeovimConfig`
Date: Sun, 19 Sep 2021 00:22:01 +0000
Message-ID: <138477.c922393284@nixpkgs.nixlore.dev>
In-Reply-To: <138477@nixpkgs.nixlore.dev>
References: <138477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138477#issuecomment-922393284
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think extraLuaPackages is supposed to extract the packages from its first argument. Try this:
```
  environment.systemPackages = with pkgs; [
    (wrapNeovimUnstable neovim-unwrapped (neovimUtils.makeNeovimConfig {
      extraLuaPackages = ps: [ ps.alt-getopt ];
    }))
  ];
```
