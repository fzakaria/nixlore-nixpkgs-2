From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Runescape (3)
Date: Sat, 22 May 2021 21:58:34 +0000
Message-ID: <124069.c846468511@nixpkgs.nixlore.dev>
In-Reply-To: <124069@nixpkgs.nixlore.dev>
References: <124069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124069#issuecomment-846468511
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah that is an issue then. So if the game updates, does what you have downloaded no longer work? Or is it more that people (like myself) won't be able to get an initial download until the hash is up todate, and then when it's working it'll self update?

It's more that the initial download of the launcher will fail. The game will continue to self-update using the launcher you have installed. Although, if you want to keep the launcher's dependencies up-to-date you will need to rebuild the launcher package, which would also fail after running `nix-collect-garbage`.

> Thank you for your your reply, I don't quite know how to move forward. I don't claim to be a nix expert, just a user. I just hope that people don't have to sacrifice small things like runescape when they switch OS :)
> 
> Do you have any ideas on how this might get fixed? Is it just a case of trying to download it and then letting it self-update once I get lucky?

Maybe we could add the source file to `propagatedUserEnvPkgs`, so it doesn't get garbage collected? I don't think there's any good solution for the initial download though since RuneScape doesn't provide a stable download source.
