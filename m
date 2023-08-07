From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: Discord with OpenASAR fails to show title bar
Date: Mon, 07 Aug 2023 17:10:49 +0000
Message-ID: <237129.c1668276827@nixpkgs.nixlore.dev>
In-Reply-To: <237129@nixpkgs.nixlore.dev>
References: <237129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237129#issuecomment-1668276827
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm able to reproducible this currently on nixos unstable with mutter. the vanilla client seems to be fine when using wayland now, and this only appears when openasar is enabled

you can try using these two commands:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure --expr \
      'with import (builtins.getFlake "nixpkgs/nixos-unstable") {};
        discord-canary.override {withOpenASAR = true;}
      '

$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure --expr \
      'with import (builtins.getFlake "nixpkgs/nixos-unstable") {};
        discord-canary                                
      '
```

these (should) result in the following
![image](https://github.com/NixOS/nixpkgs/assets/48872998/cf3a63a9-dedf-4d83-8c15-3dfc524d96c7)

![image](https://github.com/NixOS/nixpkgs/assets/48872998/8fc0f366-af05-4a86-b210-870e8f74bfcd)
