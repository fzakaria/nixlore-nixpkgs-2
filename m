From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: 0.17.2 -> 0.17.3
Date: Tue, 06 Jun 2023 16:38:59 +0000
Message-ID: <236266.c1579104301@nixpkgs.nixlore.dev>
In-Reply-To: <236266@nixpkgs.nixlore.dev>
References: <236266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236266#issuecomment-1579104301
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works on my machine if I remove both `$` in the oil update script: `latest_version === current_version`
The trailing } showing up in the sha is because node14 is now deprecated.
In pkgs/top-level/all-packages.nix, line 25653, lemmy-ui is set to nodejs_14. @happysalada I forgot why we did this, probably an error at the time.
If you remove it the update script works properly and has different hashes when I run it (I get the same `serverCargoSha256` tho).
`lemmy-ui = callPackage ../servers/web-apps/lemmy/ui.nix { };`
