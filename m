From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Erlang package set improvements
Date: Wed, 25 Aug 2021 02:07:54 +0000
Message-ID: <135450.c905111935@nixpkgs.nixlore.dev>
In-Reply-To: <135450@nixpkgs.nixlore.dev>
References: <135450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135450#issuecomment-905111935
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to override `beam.packages.erlangR24`, expecting it to propagate to `beam.packages.erlang`, but it didn't. So I looked at the expressions here and made it work, plus some other similar improvements.

You're right that `beam.packages.erlang` and `beam.packages.erlang24` evaluate to the same result before this commit. However Nix doesn't know about this, meaning that e.g. if both `beam.packages.erlang.rebar` and `beam.packages.erlangR24.rebar` are evaluated, Nix will have to evaluate it twice. In order to be able to reuse the evaluation from one to the other, we need to set `erlang = erlangR24`, which essentially just aliases the evaluation results.
