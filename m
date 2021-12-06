From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Mon, 06 Dec 2021 18:18:43 +0000
Message-ID: <148479.c987033776@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-987033776
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, it seems that `fetchSubmodules` is not true by default, declared it explicitly.

I think I partially understand why happened during testing: I usually rely on `nix repl` to incrementally build a package. I'm using nix unstable, and for some reason, building from there pulled submodules, which led me to think it was by default. Then, when I installed this in my nixos, I probably had the hash pre-cached, so it didn't fail as it should have (which is what you experienced).
