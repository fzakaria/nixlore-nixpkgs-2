From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add experimental support
Date: Wed, 08 Sep 2021 07:21:41 +0000
Message-ID: <136980.c914986755@nixpkgs.nixlore.dev>
In-Reply-To: <136980@nixpkgs.nixlore.dev>
References: <136980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136980#issuecomment-914986755
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My initial idea was to have a battery provider API available, but then I discovered that it's hidden behind `-E` flag for `bluetoothd`.

There's 2 different experimental flags:
* `--experimental` runtime flag that enables experimental APIs
* `--enable-experimental` build flag that enables experimental tools build


With that in mind I was thinking that it might be a good idea to have a switch to enable people build experimental tools.
This is now also possible with:
```nix
bluez.overrideAttrs (oldAttrs: rec {
  configureFlags = oldAttrs.configureFlags ++ [ "--enable-experimental" ];
})
```
but this looks better for my eyes:
```nix
bluez.override { enableExperimental = true; }
```

In any case, I managed to expose my bluetooth device's battery using first solution, so I don't need this anymore. Please feel free to close this PR if you think it doesn't make sense 🙂 

PS: haha, I'm not the first who confused the two [source](https://github.com/bluez/bluez/issues/132)
