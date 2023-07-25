From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun-baseline: init at 0.7.0
Date: Tue, 25 Jul 2023 07:35:26 +0000
Message-ID: <203379.c1649288698@nixpkgs.nixlore.dev>
In-Reply-To: <203379@nixpkgs.nixlore.dev>
References: <203379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203379#issuecomment-1649288698
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do see that our existing Bun package is indeed created much the same way as this one is. And we do not seem to have javascriptcore in nixpkgs yet, so it would be a bit of an undertaking to get it there.

@SuperSandro2000 does it make sense to require this to be built from source? It seems to me perhaps that in the future, the Bun derivation should instead be setup to produce a baseline and non-baseline derivation, since the build process for the two might be very comparable.

Looking at the `build.zig` file, it appears to be possible to build the baseline derivation alongside the normal derivation, but there's definitely a bit of work going into getting the infrastructure for it first.
