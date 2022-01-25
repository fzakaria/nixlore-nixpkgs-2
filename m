From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Tue, 25 Jan 2022 20:51:48 +0000
Message-ID: <135841.c1021597311@nixpkgs.nixlore.dev>
In-Reply-To: <135841@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#issuecomment-1021597311
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @blitz Thanks for your response and fix.
> 
> I tried the new changes and it behaves as follows:
> 
>     1. When I put `tuxedo-control-center` in `environment.systemPackages` in my configuration.nix it ends with the same error you said that should be sent upstream

Ah, I didn't realize that you don't use the module. Without the module, you don't get the TCC daemon and there is some dbus magic missing. So this is not expected to work.

> Edit: now it launches successfully using https://github.com/blitz/tuxedo-nixos/#usage I guess I had to kill the previous process

Yes, when you start TCC without the daemon and dbus magic it gets stuck in a weird state. I don't think there is anything we an do about it.

> Now a review of the app:

It would be interesting, if the limitations you see also happen on Ubuntu or TuxedoOS. If so, this is an upstream limitation.
