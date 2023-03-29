From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Oni2: Update Python and Update License
Date: Wed, 29 Mar 2023 06:52:42 +0000
Message-ID: <223107.c1488037017@nixpkgs.nixlore.dev>
In-Reply-To: <223107@nixpkgs.nixlore.dev>
References: <223107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223107#issuecomment-1488037017
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the build issue. Esy.sh doesn't have a proper Nix integration, so this derivation was made inherently impure, and I'm not surprised of it being broken.

There are two points of failure:
1) `oni2-fetch-deps`. This derivation performs all the impure part and unsafely fetches external dependencies. If the `outputHash` is the same as the hard-coded one, then it succeeds and that means that the source code and all dependencies are still the same and I didn't mess up at some point.
2) `oni2`. It performs almost all the building, and if it's broken, then it's some issue with updates made to Nixpkgs. 

I'll have a look at this today or tomorrow. Thanks for raising this issue.
