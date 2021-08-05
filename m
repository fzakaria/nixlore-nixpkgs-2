From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage on macOS
Date: Thu, 05 Aug 2021 23:55:55 +0000
Message-ID: <132492.c893900685@nixpkgs.nixlore.dev>
In-Reply-To: <132492@nixpkgs.nixlore.dev>
References: <132492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132492#issuecomment-893900685
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's great, thanks! Didn't know about `pkgs.pkgsCross`, that's very convenient. Just one note:
```diff
{ pkgs ? import <nixpkgs> { }
- , pkgsLinux = import <nixpkgs> { system = "x86_64-linux"; }
+ , pkgsLinux ? import <nixpkgs> { system = "x86_64-linux"; }
}:

pkgs.dockerTools.buildImage {
  name = "hello-docker";
  config = {
    Cmd = [ "${pkgsLinux.hello}/bin/hello" ];
  };
}
```
