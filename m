From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Tue, 03 Nov 2020 23:22:02 +0000
Message-ID: <99004.c721426039@nixpkgs.nixlore.dev>
In-Reply-To: <99004@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#issuecomment-721426039
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sharing `meta` seems like it'll mess up with iosevka-bin's update script, as it locates the file to update with
> 
> https://github.com/NixOS/nixpkgs/blob/f28c4a120f5cacdad318782ccdd5b3599cea7e65/pkgs/data/fonts/iosevka/update.sh#L16
> 
> @deviant is there a problem if I replace that line with the following, or similar (I see you also write to variants.nix further down)?
> 
> ```shell
> file=$(dirname "${BASH_SOURCE[0]}")/bin.nix
> ```

Not by me. I pretty much just copied that out of the common updater script. Perhaps it would be good to move iosevka-bin into a directory of its own, however? That way the file names can be more normal.
