From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs upstream uses openssl 3
Date: Tue, 25 Oct 2022 19:19:06 +0000
Message-ID: <179346.c1291027136@nixpkgs.nixlore.dev>
In-Reply-To: <179346@nixpkgs.nixlore.dev>
References: <179346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179346#issuecomment-1291027136
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you should be able to override. We do so in `pkgs/top-level/all-packages.nix` e.g.
```
  nodejs-14_x = callPackage ../development/web/nodejs/v14.nix {
    openssl = openssl_1_1;
  };
```

Also, since we build `nodejs-18_x` with `openssl_3` now, I'll close this issue.
