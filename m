From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchhg just started failed with SSL errors?
Date: Tue, 22 Dec 2020 04:22:11 +0000
Message-ID: <105202.c749329647@nixpkgs.nixlore.dev>
In-Reply-To: <105202@nixpkgs.nixlore.dev>
References: <105202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105202#issuecomment-749329647
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was definitely user error. I was not calling `nix-prefetch` properly and so it was not evaluating with an empty sha256, but just the last old sha256 that was used with a previous rev. Not sure how this was ever working.

In case it's useful, for my project, this was fixed in https://github.com/colemickens/nixpkgs-wayland/commit/e094a4d97722be96f86d98bec9a6f2224a7aa4ee.
