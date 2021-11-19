From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: 1.9.2 -> 1.9.13.2
Date: Fri, 19 Nov 2021 19:27:41 +0000
Message-ID: <146577.c974349384@nixpkgs.nixlore.dev>
In-Reply-To: <146577@nixpkgs.nixlore.dev>
References: <146577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146577#issuecomment-974349384
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada I looked through `retroarch` a bit and agree with the conclusions you came to. Unfortunate, but I think this software requires a `programs.retroarch` to work properly. This makes me wonder if `programs.retroarch.cores` as an option would be a better fit than `retroarch.withPackages` as a package... thinking

As a last shot I am trying to understand how the defaults mechanism in RetroArch works. Maybe this will be a better solution, let's see.

And yeah, I am thinking about a module instead of `retroarch.withPackages`. Also, I think we can eventually remove the `retroArchCores` and friends, since you can always do an overlay (e.g.: `retroarch.overlay { cores = with libretro; [ snes9x ]; };`).
