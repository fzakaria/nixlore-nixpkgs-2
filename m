From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make pkgsStatic set "static" argument to true
Date: Wed, 26 Aug 2020 11:16:12 +0000
Message-ID: <96223.c680816828@nixpkgs.nixlore.dev>
In-Reply-To: <96223@nixpkgs.nixlore.dev>
References: <96223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96223#issuecomment-680816828
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about this. If you keep `static` flag, it means that you can request static build with otherwise dynamic stdenv, which may or may not work (most likely not work, since glibc networking code can't be compiled statically, as I recall), but also it means that you can request dynamic build with static stdenv, which definitely will not work, since that flag was added for a reason.

So actually I expect it to be used like this:

````
{ stdenv, lib }:
stdenv.mkDerivation {
  name = "foo";
  src = { ... };
  patches = lib.optionals stdenv.targetPlatform.isStatic [./patches/fix-for-static-build.patch];
}
````
