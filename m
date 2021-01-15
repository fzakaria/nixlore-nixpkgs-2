From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam-run: can't use MIT shared memory
Date: Fri, 15 Jan 2021 17:57:30 +0000
Message-ID: <104412.c761090957@nixpkgs.nixlore.dev>
In-Reply-To: <104412@nixpkgs.nixlore.dev>
References: <104412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104412#issuecomment-761090957
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the help. I guess we are pretty close now from a working solution. On the stable channel (commit `257cbbcd3ab` which is 6 days old, i.e. more recent compared to #106409), it does not work out of the box, however, if I copy the file `/home/me/.nix-profile/bin/steam-run` and remove the line `--unshare-pid`, then it works. So I guess we want to setup `unsharePid` to false in steamrun. Btw, any reason not to default all `unshare` to false by default (at least in nixos)?
