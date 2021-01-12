From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-mini-greeter not starting none+bspwm session
Date: Tue, 12 Jan 2021 01:54:33 +0000
Message-ID: <108289.c758341691@nixpkgs.nixlore.dev>
In-Reply-To: <108289@nixpkgs.nixlore.dev>
References: <108289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108289#issuecomment-758341691
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not set the default session in the config file any more, we replaced that in the same commit by a call to AccountsService:

https://github.com/NixOS/nixpkgs/commit/8dc5ff7dcfd1c58c32004ffae25e6d31ed83d86c#diff-adb642202a7cc18b6bf16da112c9d39e95b5b576010cebbc3db2a7402a337066R210-R214

I am not sure why it does not work for mini greeter.

I would guess it works after logging in with the gtk greeter because it will tell AccountsServer that user logged in into a certain session and the next time, the mini greeter will use the last used session it will obtain from AccountsService.
