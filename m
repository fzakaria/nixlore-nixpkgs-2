From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pycrypto-2.6.1-13.1` fails to build
Date: Sat, 09 Apr 2022 11:08:25 +0000
Message-ID: <167972.c1093915255@nixpkgs.nixlore.dev>
In-Reply-To: <167972@nixpkgs.nixlore.dev>
References: <167972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167972#issuecomment-1093915255
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`weechat-otr` does not use `pycrypto` - which is an alias or "drop-in replacement" for `pycryptdome`. Instead, the plugin's code relies on the "original" but outdated `pycrypto` module, which is used with Debian's patches.

https://github.com/NixOS/nixpkgs/blob/eca01bff99ffbc88b30078d291b5ae997769b076/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix#L4-L9

As the maintainer of `weechat-otr`, I am going to take a look at this issue. Thanks for reporting :-)
