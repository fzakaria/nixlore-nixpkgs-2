From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: fix missing icon issue
Date: Fri, 18 Dec 2020 11:49:25 +0000
Message-ID: <107016.c748043778@nixpkgs.nixlore.dev>
In-Reply-To: <107016@nixpkgs.nixlore.dev>
References: <107016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107016#issuecomment-748043778
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry, I meant the task bar. Basically without this commit I don't have these icons:
![image](https://user-images.githubusercontent.com/2164118/102609830-6c85b300-412c-11eb-99b4-e95466e70bef.png)

The reason is that `makeDesktopItem` creates a new deviation containing only the `.desktop` files, so the `$out` that was in the line `icon = "$out/lib/thunderbird/chrome/icons/default/default256.png";` points to the new (nearly empty) folder created by `makeDesktopItem` instead of the one where thunderbird is installed. 

So to test, one solution is to clone this PR, and install it with `nix-env` (it you don't install it then the icons won't be made available since you need to have the appropriate `XDG_DATA_DIR` set, so should look like (maybe there is a faster solution, I'm curious if there is one):

```
$ export NIXPKGS=/tmp/nixpkgs # Import to export for nix-env after
$ git clone https://github.com/NixOS/nixpkgs/ $NIXPKGS
$ cd $NIXPKGS
$ git fetch origin pull/107016/head:2020_thunderbird_add_icon
$ git checkout 2020_thunderbird_add_icon
$ nix-env -f $NIXPKGS -iA thunderbird
```
