From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabnine: fix build
Date: Thu, 01 Oct 2020 19:32:20 +0000
Message-ID: <99312.c702351959@nixpkgs.nixlore.dev>
In-Reply-To: <99312@nixpkgs.nixlore.dev>
References: <99312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99312#issuecomment-702351959
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's for package version which does chmod $src and then ln -s on macos: 
```
❯ nix-build ~/dev/os/nixpkgs -A tabnine
/nix/store/d7mc493ywdfq7acz5wd8papf5wsacnxl-tabnine-3.1.1
❯ ls -l $(readlink ./result/bin/TabNine)
-r-xr-xr-x  1 wb  admin  12051528 Jan  1  1970 /nix/store/mkmysfrisxwz4dvl5cgyh4yrlcg05cm8-TabNine
```
https://github.com/onsails/nixpkgs/commit/7e9dc15faa76f5d62584b964bf977729489f181c
https://github.com/onsails/nixpkgs/blob/fix-tabnine-chmod/pkgs/development/tools/tabnine/default.nix
