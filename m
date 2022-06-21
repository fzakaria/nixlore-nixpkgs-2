From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscaled: running out of file descriptors on NixOS
Date: Tue, 21 Jun 2022 19:22:17 +0000
Message-ID: <177511.c1162227061@nixpkgs.nixlore.dev>
In-Reply-To: <177511@nixpkgs.nixlore.dev>
References: <177511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177511#issuecomment-1162227061
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you run the following commands and paste the output?

1. `sudo bash -c 'ls -l /proc/$(pidof tailscaled)/fd'`
2. `lsof | wc -l` (might need to install the `lsof` utility)
3. `ulimit -n`
4. `cat /proc/sys/fs/file-max`
5. `cat /proc/sys/fs/file-nr`

This will help us determine whether tailscaled is misbehaving and if theres heavy fd use on your system.
