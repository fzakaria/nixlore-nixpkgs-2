From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: init
Date: Sun, 20 Jun 2021 22:27:59 +0000
Message-ID: <127245.c864619973@nixpkgs.nixlore.dev>
In-Reply-To: <127245@nixpkgs.nixlore.dev>
References: <127245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127245#issuecomment-864619973
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can repro, It seems that with the current permissions SnapRAID cannot create the content and parity files, but will proceed as normal if they already exist. Verified by adding 
```
    touch /media/par/par.content
    touch /media/par/par.parity
    touch /media/1/1.content
    touch /media/2/2.content
    touch /media/3/3.content
```
to the init script in your config, which lets us get as far as
```
Jun 20 22:22:36 nixos snapraid[866]: Disks '/media/1/' and '/media/3/' are on the same device.
```

I assume this is because of the service hardening, I'll try to find the culprit.
