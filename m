From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage produces wrong system paths
Date: Mon, 09 Nov 2020 15:00:21 +0000
Message-ID: <102962.c724067240@nixpkgs.nixlore.dev>
In-Reply-To: <102962@nixpkgs.nixlore.dev>
References: <102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102962#issuecomment-724067240
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW: Perhaps it would make sense to switch from `symlinkJoin` to `buildEnv`? I noticed that currently, *all* sub-paths of derivations given in `contents` are linked to the image's root directory. That's not always desired, and `buildEnv` provides a `pathsToLink` option to solve exactly this problem. Not 100% sure if that would work, though!
