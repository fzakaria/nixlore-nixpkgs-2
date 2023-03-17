From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: do not install sys-include headers for cross-compilers.
Date: Fri, 17 Mar 2023 14:44:08 +0000
Message-ID: <219811.c1473952285@nixpkgs.nixlore.dev>
In-Reply-To: <219811@nixpkgs.nixlore.dev>
References: <219811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219811#issuecomment-1473952285
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce locally as: 

```
$ nix build -f. -L pkgsStatic.netbsd.compat
...
       > checking how to run the C preprocessor... x86_64-unknown-linux-musl-cpp
       > configure: error: in `/build/cvs-export/tools/compat':
       > configure: error: C preprocessor "x86_64-unknown-linux-musl-cpp" fails sanity check
       > See `config.log' for more details
```

I suspect we are using unwrapped version of `cpp` here and are missing standard `-idirafter` flags. It was previously masked by the default path. Looking to confirm.
