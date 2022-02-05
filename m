From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modprobe options in stage-1
Date: Sat, 05 Feb 2022 07:56:08 +0000
Message-ID: <157839.c1030572145@nixpkgs.nixlore.dev>
In-Reply-To: <157839@nixpkgs.nixlore.dev>
References: <157839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157839#issuecomment-1030572145
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My idea is that we would define an nixos options:

```
boot.modprobe."firmware_class".options = ["path=${config.hardware.firmware}/lib/firmware"];
```

and serialize this into the modprobe configuration file. If than someone has a non-standard kernel with some module builtin, then they could just fetch those options into their kernel commandline by reading from `boot.modprobe."firmware_class".options`.
It's more manual work but I assume that people doing these kind of things have the knowledge and reasons for going this path.
