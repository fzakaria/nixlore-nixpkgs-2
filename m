From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix glibc locales on cross endian
Date: Fri, 02 Sep 2022 14:50:49 +0000
Message-ID: <188381.c1235596011@nixpkgs.nixlore.dev>
In-Reply-To: <188381@nixpkgs.nixlore.dev>
References: <188381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188381#issuecomment-1235596011
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks reasonable, though perhaps we could to something like
```
  LOCALEDEF_FLAGS = if stdenv...;

  buildPhase = ''
    LOCALEDEF_FLAGS+=" --prefix $TMPDIR"
```
to avoid hard-coding `/tmp`?
