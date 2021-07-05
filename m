From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add upgradeFrom option to upgrade from an old postgresql version
Date: Mon, 05 Jul 2021 18:47:14 +0000
Message-ID: <129285.c874279276@nixpkgs.nixlore.dev>
In-Reply-To: <129285@nixpkgs.nixlore.dev>
References: <129285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129285#issuecomment-874279276
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you could add a warning to the option description to backup before setting the option.
And also use the `warnings` nixos option to print a warning when upgradeFrom is set to backup before activating that generation. If we want to be really safe you could even make it an option a user has to set to indicate that they have backed up their database. `upgradeFrom.package = ..`, `upgradeFrom.dbIsBackedUp = true`.

If this is to become the official way to update then the [manual](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/postgresql.xml) needs to be updated.
