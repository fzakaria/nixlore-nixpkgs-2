From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A single bad generation prevents systemd-boot-builder.py from building later generations
Date: Wed, 01 Dec 2021 08:00:09 +0000
Message-ID: <93694.c983383092@nixpkgs.nixlore.dev>
In-Reply-To: <93694@nixpkgs.nixlore.dev>
References: <93694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93694#issuecomment-983383092
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this issue.

Workaround I used:

To list generations:
`nix-env -p /nix/var/nix/profiles/system --list-generations`

To delete old generations:
`nix-env -p /nix/var/nix/profiles/system --delete-generations old`

Note: When using the live CD installer remember to update path with prefix of where your (not the live CD) system root partition was mounted. In my case, I had to add `/mnt` prefix because that is where I mounted my root partition.
