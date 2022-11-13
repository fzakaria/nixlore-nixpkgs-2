From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {montserrat,b612}: fix build
Date: Sun, 13 Nov 2022 09:03:37 +0000
Message-ID: <200953.c1312678611@nixpkgs.nixlore.dev>
In-Reply-To: <200953@nixpkgs.nixlore.dev>
References: <200953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200953#issuecomment-1312678611
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you would ask me what would be my preference when it comes to such derivation, I would definitely choose [this way](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/hubot-sans/default.nix). Why? Because it's easier for a newcomer to understand what is going on, and there is no need to deal with extra commands.

I also think it's better because when using `fetchFromGitHub`, it uncompress the whole archive in `$out` (while usually when installing font, we only need a subset of those files; *.ttf only for example), while it's not necessary, and then afterwards, we need to clean out the extra files... which is IMHO cumbersome.
