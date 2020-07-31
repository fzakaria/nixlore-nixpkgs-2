From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install-grub.pl fails when / is tmpfs
Date: Fri, 31 Jul 2020 03:35:07 +0000
Message-ID: <94210.c666895239@nixpkgs.nixlore.dev>
In-Reply-To: <94210@nixpkgs.nixlore.dev>
References: <94210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94210#issuecomment-666895239
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, my mistake, I wrote this in a hurry after an exhuasting day. Forgive my sloppiness. So I'm currently on NixOS 20.03. I need to use grub because I am using an encrypted boot parition. Here is my root file-system declaration:
```
  fileSystems."/" = {
    device = "none";
    fsType = "tmpfs";
    options = [ "defaults" "size=2G" "mode=755" ];
  };
```

The interesting thing is that the system built and deployed the first time it was run, but once I actually booted into the system and root was on the tmpfs, I couldn't rebuild any new configurations due to the mentioned error, `nixos-rebuild` failed every time. I was only able to revert thanks to a previous boot generation.
