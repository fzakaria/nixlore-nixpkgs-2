From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: Support custom fetch functions in mkYarnModules
Date: Tue, 16 Nov 2021 17:45:42 +0000
Message-ID: <140510.c970513609@nixpkgs.nixlore.dev>
In-Reply-To: <140510@nixpkgs.nixlore.dev>
References: <140510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140510#issuecomment-970513609
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can already do this now with just a little more code:

```
  yarnNix = mkYarnNix { inherit yarnLock; },
  offlineCache = callPackage yarnNix {
    fetchurl = args: pkgs.fetchurl ({ netrcPhase = ''cp ${./.netrc} $PWD/''; } // args);
  };
```

I wonder if it is worth the extra options for probably very few users who will actually use this.
