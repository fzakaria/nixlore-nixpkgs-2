From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Sun, 25 Aug 2024 16:44:48 +0000
Message-ID: <199024.c2308920698@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-2308920698
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems like the nvidia driver mamages to get dybamically linked with a library which it should not be linked with, then proceeds to somehow call into it and segfaults.
> 
> @MagicRB what library is this, also do you have more details (email, issue, prs)?

It links to `libwfb` and the segfaults occurs in `wfbFreePixmap` iirc. Ive communicate with a person from nvidia and he asked a collegue and theyve said its an "us" problem and not their fault. We're linking `nvidia_drv.so` incorrectly
