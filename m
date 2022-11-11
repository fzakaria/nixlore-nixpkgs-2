From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geometric: 0.9.7.2 -> 1.0
Date: Fri, 11 Nov 2022 15:13:22 +0000
Message-ID: <200680.r1177471467@nixpkgs.nixlore.dev>
In-Reply-To: <200680@nixpkgs.nixlore.dev>
References: <200680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200680#pullrequestreview-1177471467
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please add this:
```
  preCheck = ''
    export OMP_NUM_THREADS=2
  '';
```
On large build nodes the test tries to occupy all CPU cores, which really slows the test phase down.
