From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Fri, 17 Sep 2021 16:14:37 +0000
Message-ID: <94032.c921918602@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-921918602
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Creating a link outside of the nix store may be a solution for that no? Maybe to some temporary folders, potentially created by a startup script?

I don't think so – seems like `resolve` will just change its own working directory back to `/nix/store/7jvp10rlf867yg3d93q69zdj3938710r-davinci-resolve-17.2.1` no matter where it was executed from, so until anyone figures out how to get it to either not change directories at all or run in some user-defined directory symlinks outside the nix store (i.e. outside the directory it wants to run in) won't help. And so far I haven't had any luck with that …
