From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyd configuration is order-sensitive but the order is not being preserved
Date: Sat, 30 Sep 2023 09:01:07 +0000
Message-ID: <258083.c1741719456@nixpkgs.nixlore.dev>
In-Reply-To: <258083@nixpkgs.nixlore.dev>
References: <258083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258083#issuecomment-1741719456
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. I didn't know about these `keyd` possibilities (composite layers and `:<modifier set>`), thanks for showing them.
Unforntunately in nix, there is no easy way to preserve the order of attributes. See:
[1](https://stackoverflow.com/questions/60429398/nix-maintain-original-order-of-a-set)
[2](https://github.com/nix-community/home-manager/issues/2519)

The simplest solution I can see is to add `keyboards.<name>.extraConfig` option. E.g:
```nix
keyd = {
  enable = true;
  keyboards = {
    default = {
      settings = {
        main = {
          capslock = "layer(capslock)";
        };
      };
      extraConfig = ''
        [capslock:C]
        [capslock+shift]
        h = left
      '';
    };
  };
};
```
Will this solution satisfy you?
