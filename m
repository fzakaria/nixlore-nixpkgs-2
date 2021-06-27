From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Sun, 27 Jun 2021 10:25:56 +0000
Message-ID: <127736.c869138646@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-869138646
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next error is a little bit harder
```
 role_post=_FOR_BUILD
      export NIX_LDFLAGS${role_post}+=" -lintl"
             ^~~~~~~~~~~
/nix/store/x4m59y2c6j0vxbvkvi9c5bqsx2mfsqgz-gettext-0.21/nix-support/setup-hook:87: fatal: Invalid variable name 'NIX_LDFLAGS_FOR_BUILD+= -lintl'
```
It seems this is missing an eval somewhere.

I'm trying
```
    varName=NIX_LDFLAGS${role_post}
    eval "$varName"="${varName:-} -lintl"
    export "${varName?}"
```
