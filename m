From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Add `writeScript` function to shell package passthru
Date: Fri, 30 Jul 2021 13:07:19 +0000
Message-ID: <124080.c889880817@nixpkgs.nixlore.dev>
In-Reply-To: <124080@nixpkgs.nixlore.dev>
References: <124080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124080#issuecomment-889880817
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we're using the final Bash package I'm a bit confused why this is. I think if this cannot be fixed then the idea is pretty dead in the water.

I don't understand this as well as I'd like to, but it seems like bash is built during stage 4 of the Linux stdenv, and therefore the use of `writeTextFile` incurs a dependency on the stage 4 stdenv.

This is fixed by using `stdenv.__hatPackages.writeTextFile` instead, but this is a hack.

I'd love to see people's thoughts on how we might resolve this, since I think this is otherwise a very promising PR.
