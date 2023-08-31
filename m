From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethercalc: use buildNpmPackage
Date: Thu, 31 Aug 2023 15:18:06 +0000
Message-ID: <249605.c1701245801@nixpkgs.nixlore.dev>
In-Reply-To: <249605@nixpkgs.nixlore.dev>
References: <249605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249605#issuecomment-1701245801
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @iblech Do you know what files I need to install to make this work? The standard install phase doesn't work.
> 
> Pretty sure it's this: #245439

No it's not. This happens in `npmInstallHook`.
@NixOS/node Why would I get
```
npm ERR! code ENOTCACHED
npm ERR! request to http://github.com/component/emitter/archive/1.0.1.tar.gz failed: cache mode is 'only-if-cached' but no cached response is available.
```
in `npmInstallHook`? It seems to be happening during `npm prune`.
