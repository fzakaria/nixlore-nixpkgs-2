From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: use version info from tlpdb instead of hardcoding
Date: Mon, 20 Mar 2023 18:02:04 +0000
Message-ID: <206763.r1349136999@nixpkgs.nixlore.dev>
In-Reply-To: <206763@nixpkgs.nixlore.dev>
References: <206763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206763#pullrequestreview-1349136999
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea. Using `tlpdb.nix` as the input for its own generation feels a little clumsy to me though. I think explicitly setting `frozen` (and `year` in case of the eol version) in `default.nix` and using that to generate `tlpdb.nix` would be preferable.

We could then check in `combine` whether the `frozen` and `year` values specified in `default.nix` and locked in `tlpdb.nix` match.
