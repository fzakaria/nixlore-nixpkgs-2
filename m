From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: fix usage of git-cola-sequence-editor
Date: Tue, 08 Jun 2021 17:38:40 +0000
Message-ID: <126170.c856963151@nixpkgs.nixlore.dev>
In-Reply-To: <126170@nixpkgs.nixlore.dev>
References: <126170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126170#issuecomment-856963151
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an aside, I think we could replace `postFixup` with something like:

```nix
  preFixup = ''
    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
  '';
```

This would have the benefit of both wrapping `git-cola-sequence-editor` (currently not wrapped), and avoid double wrapping (`git-cola` is currently double-wrapped). That might be out of scope of this PR, though.
