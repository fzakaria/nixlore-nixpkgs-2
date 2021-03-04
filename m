From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build on Darwin
Date: Thu, 04 Mar 2021 14:43:57 +0000
Message-ID: <115083.c790668250@nixpkgs.nixlore.dev>
In-Reply-To: <115083@nixpkgs.nixlore.dev>
References: <115083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115083#issuecomment-790668250
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's ok to run `dockerTools` functions on darwin, and it could be useful for build performance when you have limited bandwidth with your linux builder.
```nix
{ localPkgs ? import <nixpkgs> {}
, imagePkgs ? import <nixpkgs> { system = "x86_64-linux"; }
}:

localPkgs.dockerTools.buildImage {
  name = "hello-docker";
  config = {
    Cmd = [ "${imagePkgs.hello}/bin/hello" ];
  };
}
```
You'll still need a linux remote builder images that have custom packages and such, but once the packages have been built, you can tweak the image on your mac without having to download image tarballs from a remote builder.
