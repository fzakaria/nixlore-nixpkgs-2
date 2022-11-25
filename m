From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd loads graphics driver too late
Date: Fri, 25 Nov 2022 15:28:42 +0000
Message-ID: <202846.c1327628929@nixpkgs.nixlore.dev>
In-Reply-To: <202846@nixpkgs.nixlore.dev>
References: <202846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202846#issuecomment-1327628929
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Searching through the issues led me to this: https://github.com/systemd/systemd/issues/2612

> Well, I don't see how this could ever work: we simply don't know whether there will be another KMS driver showing up or not. Device probing is full async, hence it might appear any time, and there's no point in time where we know everything has shown up. Hence wey cannot delay vconsole accordingly.

However it also mentions:

> in systemd 231-232 we reworked the vconsole font setup process, fixing various issues

While not pointing out what the reworked process looks like,
