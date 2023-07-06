From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fallout2-ce: init at 1.2.0
Date: Thu, 06 Jul 2023 04:32:10 +0000
Message-ID: <239451.c1622960582@nixpkgs.nixlore.dev>
In-Reply-To: <239451@nixpkgs.nixlore.dev>
References: <239451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239451#issuecomment-1622960582
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try with a [known release](https://archive.org/details/Interplay_Fallout_2_Win95_2000)?

As in `fallout1-ce` the _right_ thing to do is setup the `fallout.cfg` file but the below file linking is good enough for a sanity check.

```bash
curl -LO 'https://archive.org/download/Interplay_Fallout_2_Win95_2000/Interplay-Fallout2-Win95.iso'
unar Interplay-Fallout2-Win95.iso
cd Interplay-Fallout2-Win95
rm -r master.dat data # odd indeed
ln MASTER.DAT master.dat
ln CRITTER.DAT critter.dat
ln -s DATA data
nix-shell -I nixpkgs=/src/nixpkgs -p fallout2-ce --command fallout2-ce
```
![screenshot-2023-07-06T00:30:46-04:00](https://github.com/NixOS/nixpkgs/assets/3400690/647600af-206b-4bac-bd47-141cac41db69)
