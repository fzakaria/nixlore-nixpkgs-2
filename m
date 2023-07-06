From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Thu, 06 Jul 2023 03:54:53 +0000
Message-ID: <239450.c1622933599@nixpkgs.nixlore.dev>
In-Reply-To: <239450@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1622933599
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't seen that error yet, are you on x86_64?

Remember the game needs the original assets, and further is particular about the casing of the file names ([they describe this here](https://github.com/arp242/fallout1-ce#configuration)).

I've tested it with the copy I have from Steam, but also from [this copy on the Archive](https://archive.org/details/FalloutAPostNuclearRolePlayingGameUSA).

The correct way is to edit the `fallout.cfg` file but we can just use links as a test, the below works for me with the Archive version linked above.

```bash
curl -LO 'https://archive.org/download/FalloutAPostNuclearRolePlayingGameUSA/Fallout%20%28USA%29.zip'
unar Fallout%20%28USA%29.zip
unar "Fallout%20%28USA%29/Fallout - A Post Nuclear Role Playing Game (USA).bin"
cd "Fallout - A Post Nuclear Role Playing Game (USA)"
ln MASTER.DAT master.dat
ln CRITTER.DAT critter.dat
ln -s DATA data
nix-shell -I nixpkgs=/src/nixpkgs -p fallout-ce --command fallout-ce
```


![screenshot-2023-07-06T00:08:00-04:00](https://github.com/NixOS/nixpkgs/assets/3400690/3d91ede9-27cf-44dc-aa4d-92aca28c4d65)
