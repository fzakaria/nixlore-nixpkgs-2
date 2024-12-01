From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Sun, 01 Dec 2024 05:12:49 +0000
Message-ID: <206378.c2509576858@nixpkgs.nixlore.dev>
In-Reply-To: <206378@nixpkgs.nixlore.dev>
References: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378#issuecomment-2509576858
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex 
Thanks for getting back to me.
What solves it for me is specifying the path to OpenAL as a JVM argument to IntelliJ when it launches Minecraft.

If I could ask another question since you seem to know more about NixOS then me, I have that massive Nix-ld library list in my config but for some reason when I am developing any say a Golang program it never finds the X11 libraries unless I create a flake.nix shell in the directory of the project I am working with, why is that?

Edit*
After researching I see that nix-ld doesn't actually change `LD_LIBRARY_PATH` but another variable `NIX_LD_LIBRARY_PATH` so I have to put `LD_LIBRARY_PATH+=NIX_LD_LIBRARY_PATH` (effectively) in my flakes
