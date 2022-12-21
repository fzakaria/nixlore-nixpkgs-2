From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: parallelise stripping
Date: Wed, 21 Dec 2022 17:03:10 +0000
Message-ID: <207101.c1361676037@nixpkgs.nixlore.dev>
In-Reply-To: <207101@nixpkgs.nixlore.dev>
References: <207101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207101#issuecomment-1361676037
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc probably not, since there's a lot less to do:
```
[linus@geruest:~/scratch]$ nix-store -qR $(nix-instantiate '<nixpkgs>' -A hello) | xargs nix build
warning: you did not specify '--add-root'; the result might be removed by the garbage collector

[linus@geruest:~/scratch]$ find result*/ -name \*.a | wc -l
49

[linus@geruest:~/scratch]$ find result*/{bin,lib,libexec,lib64,sbin} -type f | wc -l
11357
```
We could do it as a matter of principle though.

EDIT: we can probably make savings like this on `patchShebangs` and `patchELF` though, I'll look into this.
