From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gcc13: always mangle __FILE__ into invalid store path
Date: Fri, 15 Sep 2023 17:28:05 +0000
Message-ID: <255192.c1721615911@nixpkgs.nixlore.dev>
In-Reply-To: <255192@nixpkgs.nixlore.dev>
References: <255192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255192#issuecomment-1721615911
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An attempt to use response files populated in setup hooks has at least 3 problems:
- `expandResponseParams` is empty in early bootstrap and that triggers a deficiency in `gcc-8`
- `setupHook` can't create files as `nix develop` executes `setupHooks` in a separate derivation
- something in response file file presence breaks `-lstdc++` file detection in `audiofile` package
