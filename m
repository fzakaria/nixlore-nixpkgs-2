From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Wed, 04 May 2022 13:06:34 +0000
Message-ID: <170953.c1117290808@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#issuecomment-1117290808
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda, I think I finally got it working.

A few points:
- `buildNodePackage` just absolutely seems to not work with packages where `package.json` is not at root. Specifically, even if I try very hard (by regex replacing stuff on the script, or try to fool it by making the packageName `photoprism/frontend`), there's hardcoded `cd ..`'s around (instead of something like pushd).
- Even if it did, the final (webpack) build requires ../assets to exist


My solution was to use `buildNodePackage` to just build the node dependencies, and then use `mkDerivation`  for the final `npm run build` (that calls webpack and depends on `assets`). Please let me know if there's any way to get just the output of `buildNodeDependencies`.

I've also improved the test (it now curls the login page, so should be a bit more strict with what works).

Please let me know what you think!



> see quite a few
> 
> ```
> Package mount was not found in the pkg-config search path.
> Perhaps you should add the directory containing `mount.pc'
> to the PKG_CONFIG_PATH environment variable
> Package 'mount', required by 'gio-2.0', not found
> ```

And, hmm, where do you get this error?
