From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Thu, 12 May 2022 15:01:45 +0000
Message-ID: <172583.c1125104691@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1125104691
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I think we don't have to worry about command substitution:

```
$ rg -- '--add-flags .*\$\(.*\)'
pkgs/servers/zoneminder/default.nix
192:        --add-flags "$perlFlags $out/libexec/$(basename $f)"

pkgs/applications/virtualization/docker-slim/default.nix
35:    wrapProgram "$out/bin/docker-slim" --add-flags '--state-path "$(pwd)"'

pkgs/development/interpreters/cling/default.nix
102:    --add-flags "$(cat "$compilerIncludeFlags")" \
```

So looking at it, there are no cases where command substitution this would be useful. What all those cases are doing is calculating something at **build** time (look at the examples above and it will be clear).

Of course, maybe there is some cases using other `wrapProgram` flags. But I don't think we should care too much. This really seems that it would only complicate things, and also it seems to be a bad idea from performance perspective.

So my conclusion: let's  use `WRDE_NOCMD` flag for now, and if we eventually see a case where command substitution will be useful we can revisit this later (but for me, maybe we should just leave those small cases to `wrapShellProgram` instead).
