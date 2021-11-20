From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 01:14:00 +0000
Message-ID: <146714.c974565883@nixpkgs.nixlore.dev>
In-Reply-To: <146714@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#issuecomment-974565883
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So... should we be consistent and do `retroarch.withPackages (p: with p; [ ... ])` instead of `retroarch.override { cores = with pkgs.libretro; [ ... ] }`? thinking

I mean, we could, but I still prefer the module because the situation is not ideal (for example, if I added/remove a core, until I trigger the GC this will reflect the old cores from the old derivation).

However, this is orthogonal with this PR. Even with the `programs.retroarch` we will need to support non-NixOS systems, e.g.: macOS. In this case the only option they have is to use either `override` or `withPackages`, even if it is sub-optiomal.

Now, adding `withPackages` mechanism and still having the issue doesn't seem worth it for me IMO.

So my proposal is to use `overrides` AND add `programs.retroarch`. However I think the module can come in another PR.
