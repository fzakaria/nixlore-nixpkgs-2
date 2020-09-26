From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Allow impure cache.
Date: Sat, 26 Sep 2020 11:18:55 +0000
Message-ID: <98813.c699481874@nixpkgs.nixlore.dev>
In-Reply-To: <98813@nixpkgs.nixlore.dev>
References: <98813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98813#issuecomment-699481874
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry but I still don't understand why you would want to use buildRustPackage if you want a "regular cargo setup?

* It makes the project approachable for people who don't use nix. 
* I can use tools like cargo-edit with no extra steps. 
* I can still use nix to declare and fetch my dependencies (very helpful for CI and also helps people who want to use nix locally)

My primary use case here is speeding up my CI. I have found nix very helpful in CI however full rebuilds are a source of pain. I have resorted to useing `nix-shell --run cargo build` but this means that I am bypassing a large part of the buuld I have defined, which looses features and leads to skew. 

This PR makes an option that is very similar to a regular build with just the addition of allowing caching.
