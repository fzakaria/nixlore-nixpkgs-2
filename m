From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat multiline.pl broken due to legacy Pod::Select being remove from perl
Date: Thu, 10 Dec 2020 16:41:16 +0000
Message-ID: <106506.c742639055@nixpkgs.nixlore.dev>
In-Reply-To: <106506@nixpkgs.nixlore.dev>
References: <106506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106506#issuecomment-742639055
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I was able to get `multiline.pl` work again by overriding `weechat` in an overlay to add `PodParser` to `perl`:
```nix
   weechat = super.weechat.override {
    configure = { availablePlugins, ... }: {
      plugins = with availablePlugins; [
        (perl.withPackages (p: [ p.PodParser ]))
      ] ++ [ python ];
      scripts = with super.weechatScripts; [
        wee-slack
      ] ++ self.stdenv.lib.optionals (!self.stdenv.isDarwin) [ weechat-notify-send ];
    };
  };
```

Edit: Hopefully for better clarity.
