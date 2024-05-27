From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: remove fixCmakeFiles
Date: Mon, 27 May 2024 16:28:55 +0000
Message-ID: <232522.c2133803566@nixpkgs.nixlore.dev>
In-Reply-To: <232522@nixpkgs.nixlore.dev>
References: <232522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232522#issuecomment-2133803566
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aaaah so that's what was going on. 

> changes paths like $out/etc/opt/ to $out/etc/var/empty/

Ran into one of these myself during what would otherwise be a maintenance bump of a package because `src/opt` is a folder with source files there and paths got rewritten to `src/var/empty`. A lot of head-scratching later I find this issue and the `dontFixCmake = true;` fix.

Since this PR seems a ways from being merged, maybe a quick win would be making the sed expression more specific?
https://github.com/NixOS/nixpkgs/blob/a292058564022422d26461512a1fd18bdd4f87ec/pkgs/by-name/cm/cmake/setup-hook.sh#L10

I'm not sure exactly which characters are allowed in filepaths, but at the very least `[a-zA-Z0-9]\+/opt` shouldn't be matched right?
