From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Sapling
Date: Thu, 17 Nov 2022 02:38:19 +0000
Message-ID: <201473.c1317977097@nixpkgs.nixlore.dev>
In-Reply-To: <201473@nixpkgs.nixlore.dev>
References: <201473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201473#issuecomment-1317977097
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix flakes won't work out of the box with Sapling I think; we'll need to modify `libfetchers` to add a new sapling codepath so that e.g. detect when a flake is managed by sapling, detect changes, as well as some support for `fetchSapling` to fetch repositories. The git backend is totally an implementation detail and I doubt they'll ever expose `.git` directly, which would be neccessary to make the existing code work (some wrapper like `sl git` might be possible...)

But the first thing to do is package it so users can just run `sl`, of course.

That said, I've been testing it, and Sapling indeed is quite wonderful. It solves many of the issues I've had with Nixpkgs-scale (and smaller!) repositories when using git, and I've been testing it quite a lot for the past day, including by porting several of my branches to it. I'm not signing up to package it just yet (it doesn't look especially fun to tackle...) but it will almost certainly happen soon, I hope.
