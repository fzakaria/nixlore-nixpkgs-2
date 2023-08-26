From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Allow changing the patch command
Date: Sat, 26 Aug 2023 19:35:15 +0000
Message-ID: <251622.c1694487906@nixpkgs.nixlore.dev>
In-Reply-To: <251622@nixpkgs.nixlore.dev>
References: <251622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251622#issuecomment-1694487906
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Sure, the PR that made me realize this was #250565 , when trying to apply [`250565`.patch](https://github.com/NixOS/nixpkgs/pull/250565.patch) , the file `gatherer-Cargo.lock` would not be created.
> 
> Why should a patch for `nixpkgs` itself be applied in `stdenv`? The patch linked to applies fine for me:
> 
> ```
> > curl https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/250565.patch | 
> patch -p1
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100 37372    0 37372    0     0  92274      0 --:--:-- --:--:-- --:--:-- 92276
> patching file pkgs/applications/misc/mission-center/Cargo.lock
> patching file pkgs/applications/misc/mission-center/default.nix
> patching file pkgs/applications/misc/mission-center/gatherer-Cargo.lock (renamed from pkgs/applications/misc/mission-center/proxy-Cargo.lock)
> > ls pkgs/applications/misc/mission-center/gatherer-Cargo.lock                        
> pkgs/applications/misc/mission-center/gatherer-Cargo.lock
> ```
> 
> Is it possible that the `patch` in your PATH is not GNU patch?

Oh, I found the issue, the original patch applies fine for me as well if I get it with curl, (I do have gnupatch in the path), the real problem comes from `pkgs.fetchpatch` which removes the mentions of the renames, so this PR wouldn't help at all.
