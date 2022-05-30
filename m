From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2022.5.2 -> 2022.7.0
Date: Mon, 30 May 2022 16:06:04 +0000
Message-ID: <175487.c1141312323@nixpkgs.nixlore.dev>
In-Reply-To: <175487@nixpkgs.nixlore.dev>
References: <175487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175487#issuecomment-1141312323
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feels like deja vu. Doesn't build for me:
```
ckie@cookiemonster ~/git/nixpkgs -> nixpkgs-review pr 175487
[snip]
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/ckie/.cache/nixpkgs-review/pr-175487/build.nix
error: builder for '/nix/store/imrvh8dj4bb83g6xg6k7wcgx2kifpdnw-cloudflared-2022.5.3.drv' failed with exit code 1;
       last 10 log lines:
       > {"level":"debug","message":"rpcconnect: rx (return = (answerId = 1, releaseParamCaps = false, results = (content = <opaque pointer>, capTable = [])))"}
       > {"level":"debug","error":"session idle for 50ms","sessionID":"ebee268a-c340-48d7-8f16-00bba8401e2d","message":"Session terminated"}
       > {"level":"debug","message":"rpcconnect: tx (finish = (questionId = 0, releaseResultCaps = false))"}
       > {"level":"debug","message":"rpcconnect: tx (finish = (questionId = 1, releaseResultCaps = false))"}
       > {"level":"debug","sessionID":"405efd92-e935-4ef3-9a0e-f6a8f51129e7","bytes":19,"message":"Received datagram from edge"}
       > {"level":"debug","error":"session closed by remote due to eyeball closed connection","sessionID":"405efd92-e935-4ef3-9a0e-f6a8f51129e7","message":"Session terminated"}
       > --- PASS: TestServeUDPSession (0.05s)
       > FAIL
       > FAIL       github.com/cloudflare/cloudflared/connection    5.556s
       > FAIL
       For full logs, run 'nix log /nix/store/imrvh8dj4bb83g6xg6k7wcgx2kifpdnw-cloudflared-2022.5.3.drv'.
error: 1 dependencies of derivation '/nix/store/kpc87cb4s3i5q0dkhm574i50a0h0al2j-review-shell.drv' failed to build
 
[snip]
```
