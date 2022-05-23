From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip3: init at 1.1.3
Date: Mon, 23 May 2022 10:57:44 +0000
Message-ID: <173709.c1134523624@nixpkgs.nixlore.dev>
In-Reply-To: <173709@nixpkgs.nixlore.dev>
References: <173709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173709#issuecomment-1134523624
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ajs124 Do you have an idea how to fix
> 
> ```
> ld: warning: ignoring file src/bzip3-main.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x38 0xAF 0x00 0x00 )
> ```
> 
> ?

Nope, not really. I'd just set `platforms = lib.platforms.linux;` and maybe add a comment saying that upstream has darwin (and potentially other platform) support, but that it didn't work out of the box when packaging.
