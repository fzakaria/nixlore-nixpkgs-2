From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Sat, 15 Jul 2023 17:25:10 +0000
Message-ID: <242681.c1636832230@nixpkgs.nixlore.dev>
In-Reply-To: <242681@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#issuecomment-1636832230
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried different methods and came to the conclusion that in the current version, without copying `gi-crystal` `drv`, it is impossible to generate bindings normally without hard injection in `src`. However, at the moment `gi-crystal` sees symlinked dependencies and generally works well.

If you remove the `gi-crystal` from `shards.nix`, then you can just manually copy the `gi-crystal` from its `derivation`:
```
mkdir lib/gi-crystal
cp -r ${gi-crystal}/* lib/gi-crystal
```
And then generate all bindings that you need:
```
chmod +w lib/gi-crystal/src/auto
${gi-crystal}/bin/gi-crystal -o lib/gi-crystal/src/auto
```
 I don't think there is any other way to do it better.
 
 @GeopJr, can you review `gi-crystal` source patches?
 
 I can split this PR into `gi-crystal: init` and `collision: init` if everyone likes the way it works.
