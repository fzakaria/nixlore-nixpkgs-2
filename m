From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make getExe (writeScript x y) work
Date: Wed, 21 Dec 2022 17:32:01 +0000
Message-ID: <173675.c1361719727@nixpkgs.nixlore.dev>
In-Reply-To: <173675@nixpkgs.nixlore.dev>
References: <173675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173675#issuecomment-1361719727
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like `nix run` would need to change in any case.

> what if we instead check if meta.mainProgram is an absolute path and use that if so

I think there's an unwritten rule that `meta` should not contain store references.
Also the default executable location is normal data that we use in normal expressions, not metadata.

> opinions?

Another way to approach this, is to make `writeScript` return a `writeScriptBin` package with `outPath` set to the main executable. Single-file store paths are a forward compatibility mistake anyway, so maybe we should be thinking in this direction? Then `nix run` could check whether `outPath` is a store path _with subpath_, and if so, run that.
