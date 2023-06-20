From: "ashsystems" <ashsystems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Tue, 20 Jun 2023 13:02:53 +0000
Message-ID: <179323.c1598729682@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1598729682
X-GitHub-Login: ashsystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Attempting to use a bash script to replicate the function of the rust program will not work. If you do try this, or like me tried it thinking it was the correct way, minecraft will launch, and it will use the dedicated GPU, however fabric, and any mods for it will not be loaded AT ALL. no error messages, no logs, nothing.
> 
> This seems odd, any idea why? What about launching via something like switcherooctl?

absolutely no idea. the issue with something like `switcherooctl` is that you would need a bash script or other program to launch it anyway, since the minecraft launch command must be only an executable, no shell arguments or anything (which i *assume* would cause the same issue, although i have not checked this).

notes:
- I'm assuming that something that bash does / running an interpreted script must somehow affect how minecraft runs (no clue why). this still does not explain how the failure mode of this is to **launch vanilla minecraft** instead of just crashing like a normal program
- it appears that using `.exec()` is not necessary (in the env var setting script), `.spawn()` also works fine
