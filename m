From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Sat, 21 May 2022 05:30:53 +0000
Message-ID: <172583.c1133538468@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1133538468
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the author of the runtime expansion (RTE) used as an example, is like to point out that the RTE was only used because it was possible, as a half hack to allow users to choose Wayland vs X for GUI programs without having multiple installs.

In this particular case, I believe a shell wrapper is justified and there are no scripts that will use the wrapped GUI programs on shebang lines. If a shell wrapper is not desired, a tiny single-purpose wrapper binary could be written that calls the regular binary wrapper of the GUI program.

Furthermore, IMHO the spirit of makeWrapper is to make the wrapped program behave correctly on Nix. I can't think of a use case for RTE for that purpose.

So, before trying to add RTE to makeBinaryWrapper, why not look for other examples of it in use? I think you'll not find any that justify adding generic support for RTE. Instead, we can split the wrapper into a static makeBinaryWrapper and a shell makeWrapper that calls it.
