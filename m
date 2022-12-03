From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sat, 03 Dec 2022 14:18:47 +0000
Message-ID: <201734.c1336169641@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#issuecomment-1336169641
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python change has an the order of a 10% performance cost, whereas the preceding changes cost only half a percent.
Maybe something isn't quite right about the python change. This could probably be resolved by simplifying the python packaging to use overlay style attrs instead of the current solution wrapping mkDerivation, which is far more complicated to reason about, to implement correctly, or to evaluate.
