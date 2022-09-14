From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CheckMeta does not work
Date: Wed, 14 Sep 2022 09:57:06 +0000
Message-ID: <191124.c1246523976@nixpkgs.nixlore.dev>
In-Reply-To: <191124@nixpkgs.nixlore.dev>
References: <191124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191124#issuecomment-1246523976
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, I think I found the issue: The meta type check is not started if the package has other issues. This is a bug only surfaced through #177272. See the line `else let res = checkMeta (attrs.meta or {}); in if res != [] then` in `check-meta.nix`, it does not apply if any other conditions above matched. At the moment this only works because all entries have `valid = "no";` which stops the evaluation anyways.

This should reproduce on master on insecure or unfree packages. The derivation will fail with the usual warning, but actually it should fail with "invalid meta" instead.
