From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Sat, 10 Oct 2020 18:09:08 +0000
Message-ID: <100085.c706589451@nixpkgs.nixlore.dev>
In-Reply-To: <100085@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#issuecomment-706589451
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest you use `fetchzip` instead of `fetchurl` as suggested above and add a comment like:

> The build generates object files (`.x`) from module files (`.m`). To be able to invalidate object file, it contains the `mtime` of the corresponding module file at the time of the build. When a file is installed to Nix store its `mtime` is set to `1`, so the `mtime` field in the object file would no longer match and Miranda would try to regenerate it at the runtime, even though it is up to date. Using `fetchzip` will make all the source files have `mtime=1` from the start so this mismatch cannot occur.
