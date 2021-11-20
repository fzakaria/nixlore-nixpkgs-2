From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 01:09:38 +0000
Message-ID: <146714.c974565049@nixpkgs.nixlore.dev>
In-Reply-To: <146714@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#issuecomment-974565049
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No because when the path doesn't exist RetroArch will default to the default config (that is now up-to-date).

Ah, sorry. I missed that part.

So... should we be consistent and do `retroarch.withPackages (p: with p; [ ... ])` instead of `retroarch.override { cores = with pkgs.libretro; [ ... ] }`? :thinking:
