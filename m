From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: prefix PATH of fuse
Date: Tue, 10 Jan 2023 18:58:17 +0000
Message-ID: <164894.c1377711102@nixpkgs.nixlore.dev>
In-Reply-To: <164894@nixpkgs.nixlore.dev>
References: <164894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164894#issuecomment-1377711102
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was using rclone inside a systemd service and it complained about not being able to find `fusermount`. This issue is known and documented here https://rclone.org/commands/rclone_mount/#systemd .
> 
> > Since mounting requires the fusermount program, rclone will use the fallback PATH of /bin:/usr/bin in this scenario. Please ensure that fusermount is present on this PATH.

Thanks for the explanation. So it do calls `fusermount` in practice and the PATH is necessary.

> > Then rclone needs fusermount in the first place, rather than calling mount(2) directly?
> 
> I dont know, you would have to ask the rclone dev team. Did this PR cause any problems for you ?

Not really any problems. I just found this PR suspicious when doing #209128.
