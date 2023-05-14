From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transparent import of json and toml files
Date: Sun, 14 May 2023 17:16:30 +0000
Message-ID: <231885.c1546951138@nixpkgs.nixlore.dev>
In-Reply-To: <231885@nixpkgs.nixlore.dev>
References: <231885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231885#issuecomment-1546951138
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[As this was originally reported in NixOS/nix]
This would be more appropriate for Nixpkgs `lib`.

Nix itself has the requirement that expressions should be reproducible, which is a significant liability for any new builtin.
For instance, changing the behavior for `.yaml` files might technically be a breaking change.
Other potential improvements are likely also breaking changes and therefore can not be made to this builtin.

Nixpkgs `lib` doesn't suffer from this problem because it is pinned or locked by users who care about reproducing their expressions. It also does not burden alternate implementations of the Nix language.
