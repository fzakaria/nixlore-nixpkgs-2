From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Tue, 12 Sep 2023 14:00:49 +0000
Message-ID: <254647.c1715786391@nixpkgs.nixlore.dev>
In-Reply-To: <254647@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#issuecomment-1715786391
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that there is still the release notes entry missing before this can be merged other then that I build a small script that converts .nmconnection files to the needed nix code https://github.com/Janik-Haag/nm2nix if no one disagrees I would add that to the description of the module option. 

There is one small problem with the current implementation and that is that once a profile was created it will only get deleted after a reboot because there is now way to tell nix to delete the old files, one way to circumvent that would be to name every profile created by this module after a pattern like `${profile.id}-declarative.nmprofile` and at every unit start delete `*-declarative.nmprofile` but that feels a bit hacky and might cause other profiles to get deleted (even if it is unlikely)
