From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Even more minimal JRE
Date: Tue, 26 Apr 2022 20:59:55 +0000
Message-ID: <169775.c1110243218@nixpkgs.nixlore.dev>
In-Reply-To: <169775@nixpkgs.nixlore.dev>
References: <169775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169775#issuecomment-1110243218
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We run the risk of having so many JREs in the end that we duplicate all that minimalism into a huge pile of bloat.

If only jlink didn't bundle most things up into a single file, we could symlink the hell out of this and have sharing between all variations of the same JRE version. That doesn't seem feasible for now.

So, pragmatically, you'll want to change the default minimal JRE and make sure that most packages that use it still work.
I don't expect much trouble from removing the headers and man pages. Zipping may not be reproducible, depending on how that's implemented. It may then also defeat the hard link optimization in the Nix store.
