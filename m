From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: unstable-2022-09-06 -> unstable-2023-03-31
Date: Thu, 02 Feb 2023 06:07:15 +0000
Message-ID: <213619.c1413202451@nixpkgs.nixlore.dev>
In-Reply-To: <213619@nixpkgs.nixlore.dev>
References: <213619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213619#issuecomment-1413202451
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the segfault is only present in NixOS 22.11
```
⌁65% [:~] 51s % nix-shell -p plasma-workspace -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-22.11.tar.gz --run "plasmashell -v"   
plasmashell 5.26.4
/tmp/nix-shell-59106-0/rc: line 3: 62394 Segmentation fault      (core dumped) plasmashell -v
⌁64% [:~] 5s 139 % nix-shell -p plasma-workspace -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz --run "plasmashell -v"
plasmashell 5.26.5
⌁64% [:~] 4s % nix-shell -p plasma-workspace -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz --run "plasmashell -v"      
plasmashell 5.26.5
⌁64% [:~] 5s %
```
So I changed latte-dock to include `plasma-workspace` instead of `kde-cli-tools`. Now I cannot really test it unless I update my whole system to unstable or master, since I am running NixOS stable, the different QT versions can't be run at the same time.
`[Fatal : 11:32:34.3535] - "Cannot mix incompatible Qt library (5.15.7) with this library (5.15.8)"`. 

EDIT: I will try that in a VM in the next few days. Or maybe by running X without plasma.
