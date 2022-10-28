From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EBTKS: mark as broken on aarch64-darwin
Date: Fri, 28 Oct 2022 22:26:43 +0000
Message-ID: <197068.c1295556314@nixpkgs.nixlore.dev>
In-Reply-To: <197068@nixpkgs.nixlore.dev>
References: <197068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197068#issuecomment-1295556314
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not add, as mentioned in the PR,

```nix
  NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) "-Dfinite=isfinite";
```

?
