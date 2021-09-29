From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add experimental support
Date: Wed, 29 Sep 2021 12:56:27 +0000
Message-ID: <136980.c930149082@nixpkgs.nixlore.dev>
In-Reply-To: <136980@nixpkgs.nixlore.dev>
References: <136980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136980#issuecomment-930149082
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've asked `bluez` maintainers what is hidden behind `--enable-experimental` and received this [answer](https://github.com/bluez/bluez/issues/204#issuecomment-917226633). The value of having the switch here is pretty low, so I'm closing this PR 🙂 
If you still need this, you can use the following override: 
```nix
bluez.overrideAttrs (oldAttrs: rec {
  configureFlags = oldAttrs.configureFlags ++ [ "--enable-experimental" ];
})
```
