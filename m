From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: prefix PATH of fuse
Date: Sun, 08 Jan 2023 22:01:22 +0000
Message-ID: <164894.c1374937741@nixpkgs.nixlore.dev>
In-Reply-To: <164894@nixpkgs.nixlore.dev>
References: <164894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164894#issuecomment-1374937741
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the PATH suffix is only used when /run/wrappers is not accessible, but the process has root permission to mount/umount, yes? 

I dont know about the first part, but yes to the second part. I was using rclone inside a systemd service and it complained about not being able to find `fusermount`. This issue is known and documented here https://rclone.org/commands/rclone_mount/#systemd . 

> Since mounting requires the fusermount program, rclone will use the fallback PATH of /bin:/usr/bin in this scenario. Please ensure that fusermount is present on this PATH.

> Then rclone needs fusermount in the first place, rather than calling mount(2) directly? 

I dont know, you would have to ask the rclone dev team. Did this PR cause any problems for you ?
