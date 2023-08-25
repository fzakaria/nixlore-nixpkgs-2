From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris: Fails to start since 23.05
Date: Fri, 25 Aug 2023 13:55:59 +0000
Message-ID: <236231.c1693400524@nixpkgs.nixlore.dev>
In-Reply-To: <236231@nixpkgs.nixlore.dev>
References: <236231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236231#issuecomment-1693400524
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've figured out what's going on.
$ ls -lad ~/.cache
lrwxrwxrwx 1 myuser users 22 10. Jul 2022  /home/myuser/.cache -> /var/tmp/myuser/.cache
Since the update to 23.05 Lutris apparently wants to use ~/.cache/lutris. Which breaks, because the Lutris-wrapper remounts pretty much everything read-only.
So /var/tmp should be added to the writeable mounts
