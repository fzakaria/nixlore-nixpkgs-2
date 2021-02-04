From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [A rather critical bugfix] fetchzip: fix `extraPostFetch` concatenation
Date: Thu, 04 Feb 2021 15:38:27 +0000
Message-ID: <111932.c773400538@nixpkgs.nixlore.dev>
In-Reply-To: <111932@nixpkgs.nixlore.dev>
References: <111932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111932#issuecomment-773400538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @oxij! This should definitely be merged as soon as possible. Is there some way that we can re-evaluate fixed point derivations through `nixpkgs-review`, so we can catch issues like these before they're merged?

No, maybe related https://github.com/NixOS/rfcs/pull/84

This probably requires a recalculation of all fetchFromGitBucket. 

> fetchzip { ..., extraPostFetch = ''rm -f "$out"/some-file''; }

Thats why you should always use

```
fetchzip {
  ...;
  extraPostFetch = ''
    rm "$out"/some-file
  '';
}
```

Also the -f should be removed.

Does that require a backport?
