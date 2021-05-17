From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zod: 2011-03-18 -> 2011-09-06
Date: Mon, 17 May 2021 15:57:06 +0000
Message-ID: <123180.rc633658280@nixpkgs.nixlore.dev>
In-Reply-To: <123180.patch.a75e32a0d077@nixpkgs.nixlore.dev>
References: <123180@nixpkgs.nixlore.dev> <123180.patch.a75e32a0d077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123180#discussion_r633658280
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/zod/default.nix b/pkgs/games/zod/default.nix
> @@ -1,46 +1,105 @@
> [...]
> +      # the Idea is to apply the scalingFactor to all positions and sizes and I tested 1,2,3 and 4
> +      # 2,3,4 look acceptable on my 4k monitor and 1 is unreadable.
> +      # also the ./ in the run command is removed to have easier time starting the game
> +      patchPhase = ''
> +        substituteInPlace zod_launcher_src/zod_launcherFrm.cpp \
> +          --replace 'message = wxT("./zod");' 'message = wxT("zod");' \
> +          --replace 'SetSize(8,8,545,376);' 'SetSize(8,8,545*${toString scalingFactor},376*${toString scalingFactor});'
> +        sed -i zod_launcher_src/zod_launcherFrm.cpp -e 's/wx\([PS][a-z]*\)(\([^,]*\),\([^,]*\))/wx\1(${toString scalingFactor}*\2,${toString scalingFactor}*\3)/g'

I think it would be much cleaner if we had this as a dedicated patch file and used `substituteAll` and passed the scalingFactor into that.
