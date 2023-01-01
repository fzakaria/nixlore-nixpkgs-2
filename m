From: "jbgosselin" <jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lima: 0.13.0 -> 0.14.2
Date: Sun, 01 Jan 2023 23:47:46 +0000
Message-ID: <206285.c1368567696@nixpkgs.nixlore.dev>
In-Reply-To: <206285@nixpkgs.nixlore.dev>
References: <206285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206285#issuecomment-1368567696
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this.
> 
> `vz` appears not to be supported:
> 
> ```
> limactl start template://experimental/vz                                                                                                                                             ~
> ? Creating an instance "vz" Proceed with the current configuration
> FATA[0005] vm driver 'vz' needs macOS 13 or later (Hint: try recompiling Lima if you are seeing this error on macOS 13) 
> ```
> 
> I assume this is because `nixpkgs` doesn't use the macOS 13 SDK? All of the required entitlements are present on the executable, and I'm running (and building on) macOS 13.1, but I see that `lima`'s Makefile disables it when the SDK is too old:
> 
> https://github.com/lima-vm/lima/blob/baca0e7ecd1b3515f471d2eb60fdbb0864e9a487/Makefile#L19

Yeah you're right, looks like xcrun is only running at `10.12` whatever the version of macos installed. I don't know how to tell nix to use a more up to date version of the SDK if available on the host machine.
