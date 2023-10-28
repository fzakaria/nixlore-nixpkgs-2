From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi7: 7.4.156 -> 7.5.176
Date: Sat, 28 Oct 2023 21:04:55 +0000
Message-ID: <257104.c1783920777@nixpkgs.nixlore.dev>
In-Reply-To: <257104@nixpkgs.nixlore.dev>
References: <257104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257104#issuecomment-1783920777
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wegank This broke my unifi controller. I'm using an older version as the new one is not compatible with my AP's and now see:
> 
> ```
> root@birne:~/ > journalctl -fu unifi.service
> Oct 16 09:58:55 birne systemd[1]: Started UniFi controller daemon.
> Oct 16 09:58:56 birne java[550380]: Unrecognized option: --add-opens
> Oct 16 09:58:56 birne java[550380]: Error: Could not create the Java Virtual Machine.
> Oct 16 09:58:56 birne java[550380]: Error: A fatal exception has occurred. Program will exit.
> ```
> 
> There should be a check or warning making the new `--add-opens` parameter optional [here](https://github.com/NixOS/nixpkgs/pull/257104/files#diff-5834a9cebfb2c9d2d6863e68be9c225f325f77d1c5a1a5e55f66fa3298995a93R9)

Sorry for the delay. There was a check, but the author clearly forgot to add parentheses. Opened #264036.
