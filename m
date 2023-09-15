From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kbin
Date: Fri, 15 Sep 2023 20:06:44 +0000
Message-ID: <237307.c1721786386@nixpkgs.nixlore.dev>
In-Reply-To: <237307@nixpkgs.nixlore.dev>
References: <237307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237307#issuecomment-1721786386
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess a NixOS module will be mandatory here since `kbin` is an application. Right?

Packaging it is the easiest part now, I believe... here's something I did quickly:

```nix
{ fetchgit, lib, php82 }:

php82.buildComposerProject (finalAttrs: {
  pname = "kbin";
  version = "0.0.1";

  src = fetchgit {
    url = "https://codeberg.org/Kbin/kbin-core/";
    rev = "cc727b9133b60fe7411b8c4dbd90c0319d225916";
    hash = "sha256-oBJ6JNxTJxXabmEBHIRWGYUuAN2Es32S35+QNbIi1SY=";
  };

  preConfigure = ''
    cp .env.example .env
  '';

  composerNoPlugins = false;
  php = php82.withExtensions({enabled, all}: enabled ++ [ all.amqp all.redis ]);
  vendorHash = "sha256-lv13ze8PlJyOMDIrXrPzvQr4AgDpYx8Ns9+lUEFUEJ4=";
})
```

And then, run it with `APP_CACHE_DIR=/tmp APP_LOG_DIR=/tmp/log symfony serve --dir=./result/share/php/kbin/`

However, I'm curious to see how you're going to do with the rest.
