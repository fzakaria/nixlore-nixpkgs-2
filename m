From: "Alejandro-Villa" <Alejandro-Villa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starsector
Date: Thu, 27 Oct 2022 12:53:29 +0000
Message-ID: <193852.c1293483069@nixpkgs.nixlore.dev>
In-Reply-To: <193852@nixpkgs.nixlore.dev>
References: <193852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193852#issuecomment-1293483069
X-GitHub-Login: Alejandro-Villa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, looking at how the `starsector.sh` and `.starsector.sh-wrapped` work I suspect that the argument `-Dcom.fs.starfarer.settings.paths.logs=.` is the main problem because the nix store is read-only and the game tries to write to a log file.

I will try to submit a patch but I leave the probable cause here just in case someone else has the same issue.
