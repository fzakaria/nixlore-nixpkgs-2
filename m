From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/release: deprecate phases
Date: Thu, 23 Nov 2023 09:52:30 +0000
Message-ID: <216060.c1824092737@nixpkgs.nixlore.dev>
In-Reply-To: <216060@nixpkgs.nixlore.dev>
References: <216060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216060#issuecomment-1824092737
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stunkymonkey It seems that run command ignores the `src` input. I.e. the channel is empty now.
You can test this like this `nix-build -A releaseTools.channel --arg src ./. --argstr name test`.

Maybe it is better to revert to `mkDerivation` and disable the unneeded phases with `dontConfigure` and `dontBuild` instead.
