From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.labgrid: init at 0.3.1
Date: Mon, 25 Jan 2021 00:25:41 +0000
Message-ID: <110717.c766468778@nixpkgs.nixlore.dev>
In-Reply-To: <110717@nixpkgs.nixlore.dev>
References: <110717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110717#issuecomment-766468778
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Labgrid also has a check for a specific pyserial port we maintain in the project.
> Not sure how to deal with this and whether packaging the fork for nixos is fine.

If required you can maintain a fork of pyserial in the labgrid project directory.

The `gitAndTools.gitstatus` package has a similiar relationship to a libgit2 fork if you're interested in how it's done.

https://github.com/NixOS/nixpkgs/blob/eccdb601c1662e96951c1ec8e23791c9d5ef8814/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix#L14

You can simply take the original pyserial package and override what is different, most probably the `src` attribute, like in https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/git-and-tools/gitstatus/romkatv_libgit2.nix
