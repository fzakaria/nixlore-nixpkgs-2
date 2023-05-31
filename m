From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.sourceSubdirs: init
Date: Wed, 31 May 2023 10:24:44 +0000
Message-ID: <234297.c1569924287@nixpkgs.nixlore.dev>
In-Reply-To: <234297@nixpkgs.nixlore.dev>
References: <234297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234297#issuecomment-1569924287
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be great to get feedback if this works for your use case.

I was hoping you'd chime in with a better way! I tried it, but it doesn't look like it works:
```
error: the string 'gqwi6j6d4l9zs8svwhzwbxnglv3zwzl3-source' is not allowed to refer to a store path (such as '')

       … while evaluating anonymous lambda

       at /nix/store/2pplzbz7d5jmi4mnqmfi7lds5bz2z5hx-source/lib/filesystem.nix:40:6:

           39|     # Nix <2.14 compatibility shim
           40|     (path:
             |      ^
           41|       if ! pathExists path

       … from call site

       at /nix/store/2pplzbz7d5jmi4mnqmfi7lds5bz2z5hx-source/lib/fileset.nix:494:8:

          493|     in
          494|     if pathType entryPoint != "directory" then
             |        ^
          495|       # This would also be caught by the `may be influenced` condition further down, because of how files always set their containing directories as the base

       … while evaluating 'importToStore'

       at /nix/store/2pplzbz7d5jmi4mnqmfi7lds5bz2z5hx-source/lib/fileset.nix:453:19:

          452|   */
          453|   importToStore = { name ? "source", base ? entryPoint, entryPoint, fileset }:
             |                   ^
          454|     let

       … from call site
```
My `entryPoint` is the result of `lib.cleanSource`, so it's itself a store path.  It seems like unlike `cleanSource`, the filesystem stuff doesn't compose — it should just merge the filters like `cleanSource` does, because otherwise even if you can fix the reference problem there'll be a redundant intermediate copy.
