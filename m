From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: fix ui commit hash
Date: Sat, 26 Aug 2023 14:42:21 +0000
Message-ID: <250396.c1694360023@nixpkgs.nixlore.dev>
In-Reply-To: <250396@nixpkgs.nixlore.dev>
References: <250396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250396#issuecomment-1694360023
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops @happysalada, turns out the solution is to simply move the substitution into the `patchPhase`.

This seems to build fine for me, although I can't test the functionality as the server I'm using is on a separate machine:

```nix
    patchPhase = ''
      substituteInPlace ./package.json \
        --replace '$(git rev-parse --short HEAD)' "${src.rev}" \
        --replace 'yarn clean' 'yarn --offline clean' \
        --replace 'yarn run rimraf dist' 'yarn --offline run rimraf dist'
    '';
```

The other 2 patches are simply to stop yarn from throwing these warnings:
`warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.`
