From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junixsocket: 1.3 -> 2.3.4
Date: Sat, 21 Nov 2020 09:42:17 +0000
Message-ID: <98130.c731555063@nixpkgs.nixlore.dev>
In-Reply-To: <98130@nixpkgs.nixlore.dev>
References: <98130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98130#issuecomment-731555063
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also strongly recommend first trying to build from source. Maybe darwin support could even be recovered then. junixsocket changed the build system from ant to maven, and maven support in nixpkgs is not as well-documented as it could be. That makes it harder. Still, could you try?

Here is an example maven project: https://github.com/NixOS/nixpkgs/blob/e7fe577d9803885d1191c6612b95c246cb605dde/pkgs/development/java-modules/maven-hello/default.nix With a bit of luck, junixsocket will work in a similar way and doesn't need much special tweaking. If it does, we can call in some people who have packaged with maven before.

If you just want a quick result, you can also turn this MR into one that doesn't replace `junixsocket-1.3` by `junixsocket-2.3.2`, but instead just adds a new package `junixsocket-bin-2.3.2` which takes the JAR, and leave building from source for later.
