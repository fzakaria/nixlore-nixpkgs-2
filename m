From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: unconditionally disable guileSupport on bootstrap
Date: Fri, 15 Jul 2022 21:19:56 +0000
Message-ID: <181536.c1185952705@nixpkgs.nixlore.dev>
In-Reply-To: <181536@nixpkgs.nixlore.dev>
References: <181536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181536#issuecomment-1185952705
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added simplest test:

```nix
  passthru.tests = {
    # make sure that the override doesn't break bootstrapping
    gnumakeWithGuile = gnumake.override { guileSupport = true; };
  };
```
