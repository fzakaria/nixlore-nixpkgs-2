From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wake-On-Lan won't work, after poweroff
Date: Mon, 04 Jan 2021 07:35:25 +0000
Message-ID: <91352.c753810326@nixpkgs.nixlore.dev>
In-Reply-To: <91352@nixpkgs.nixlore.dev>
References: <91352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91352#issuecomment-753810326
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check why and open a new issue? And please @mention me in it.

It should normally run at boot from the init script (`/run/current-system/init`), look for the local-cmds script and its content:
```
$ grep -A "Run any user-specified commands." /run/current-system/init
# Run any user-specified commands.
/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/bash /nix/store/57lq03y2aqlcasw0fabfvghjwf15g4x5-local-cmds

$ cat /nix/store/57lq03y2aqlcasw0fabfvghjwf15g4x5-local-cmds
(should contain ethtool something)
```

I don't like the way the powerUpCommands are run, it would be much simpler/robust to define a service to start at boot, but I don't see why it wouldn't work unless you mess with the stage2 setup, at which point I'm not sure what to guarantee...
Oh, what arch are you doing that on? aarch64 boot with uboot might be different?
