From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: add profiler support
Date: Mon, 11 Jul 2022 13:00:58 +0000
Message-ID: <181099.c1180381348@nixpkgs.nixlore.dev>
In-Reply-To: <181099@nixpkgs.nixlore.dev>
References: <181099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181099#issuecomment-1180381348
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed it works:

```
$ nix-build -A gjs
$ env GI_TYPELIB_PATH= nix-shell -I nixpkgs=$PWD -p gobject-introspection -p gtk3 -p sysprof --run fish
$ sysprof-cli --gjs --gtk -- result/bin/gjs ~/Projects/gjs/examples/gtk-application.js
$ sysprof capture.syscap
```
