From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Thu, 18 Mar 2021 14:47:22 +0000
Message-ID: <116747.c801988941@nixpkgs.nixlore.dev>
In-Reply-To: <116747@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#issuecomment-801988941
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested building a basic example app from the source and it works:
```
 > nix repl . --arg config '{ android_sdk.accept_license = true; }'
Welcome to Nix version 2.3.10. Type :? for help.

Loading '.'...
Added 13609 variables.

nix-repl> androidPkgs = androidenv.composeAndroidPackages { includeNDK = true; ndkVersion = "21.3.6528147"; }

nix-repl> :b gomobile { androidPkgs = androidPkgs.androidsdk; }                                               
[1 built, 0.0 MiB DL]

this derivation produced the following outputs:
  out -> /nix/store/q3dypm31bg33jxx2i4vbx452klbi6yqi-gomobile-20200622-33b8054

 > GOMOBILE_PKG=/nix/store/q3dypm31bg33jxx2i4vbx452klbi6yqi-gomobile-20200622-33b8054    

 > $GOMOBILE_PKG/bin/gomobile build $GOMOBILE_PKG/src/golang.org/x/mobile/example/basic

 > ls -l basic.apk 
-rw-r--r-- 1 sochan sochan 11973963 Mar 18 15:40 basic.apk
```
