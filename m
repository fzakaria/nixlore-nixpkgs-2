From: "TeamLinux01" <TeamLinux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs.steam missing Network Transfer firewall port option.
Date: Mon, 19 Jun 2023 02:13:57 +0000
Message-ID: <238305.c1596385242@nixpkgs.nixlore.dev>
In-Reply-To: <238305@nixpkgs.nixlore.dev>
References: <238305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238305#issuecomment-1596385242
X-GitHub-Login: TeamLinux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some testing and it seems that it requires at least one other Steam TCP/UDP port to be open besides the 24070/TCP, as just opening that port had the same transfer failure.

I ended up opening ports:
TCP 24070, 27015-27050
UDP 3478, 4379-4380, 27000-27100

It works with those ports open. I will try to find which other port is required for it to function.
