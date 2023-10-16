From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi7: 7.4.156 -> 7.5.176
Date: Mon, 16 Oct 2023 11:23:40 +0000
Message-ID: <257104.c1764260690@nixpkgs.nixlore.dev>
In-Reply-To: <257104@nixpkgs.nixlore.dev>
References: <257104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257104#issuecomment-1764260690
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank This broke my unifi controller. I'm using an older version as the  new one is not compatible with my AP's and now see:
```
root@birne:~/ > journalctl -fu unifi.service
Oct 16 09:58:55 birne systemd[1]: Started UniFi controller daemon.
Oct 16 09:58:56 birne java[550380]: Unrecognized option: --add-opens
Oct 16 09:58:56 birne java[550380]: Error: Could not create the Java Virtual Machine.
Oct 16 09:58:56 birne java[550380]: Error: A fatal exception has occurred. Program will exit.
```
There should be a check or warning making the new `--add-opens` parameter optional [here](https://github.com/NixOS/nixpkgs/pull/257104/files#diff-5834a9cebfb2c9d2d6863e68be9c225f325f77d1c5a1a5e55f66fa3298995a93R9)
