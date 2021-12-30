From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{django-redis,redis,hiredis,packaging,lz4}: update and refactor
Date: Thu, 30 Dec 2021 22:33:18 +0000
Message-ID: <152550.c1003201379@nixpkgs.nixlore.dev>
In-Reply-To: <152550@nixpkgs.nixlore.dev>
References: <152550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152550#issuecomment-1003201379
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For macos' sake, `django-redis` needs to have its redis process explicitly killed after the tests:

```
  preCheck = ''
    ${pkgs.redis}/bin/redis-server &
    REDIS_PID=$!
  '';

  postCheck = ''
    kill $REDIS_PID
  '';
```

Else the remaining process causes the build to hang. This is possibly related to the lack of sandboxing.
