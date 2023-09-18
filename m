From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.39.1 -> 2.39.2
Date: Mon, 18 Sep 2023 19:18:10 +0000
Message-ID: <249924.c1724229021@nixpkgs.nixlore.dev>
In-Reply-To: <249924@nixpkgs.nixlore.dev>
References: <249924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249924#issuecomment-1724229021
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected a segmentation fault in `update-desktop-database` to this commit. 

`system-path> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 22:    31 Segmentation fault      (core dumped) /nix/store/723nhfsks9yhm1dig5pbldjivglnnj1m-desktop-file-utils-0.26/bin/update-desktop-database $out/share/applications`

triggering it seems as simple as adding helix to environment.systemPackages (or any other package that has a desktop application file, such as `fish`)

edit: opened linked issue
