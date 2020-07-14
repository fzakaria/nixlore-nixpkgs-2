From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo update request.can't use FOLLOW and NOFOLLOW on security.sudo
Date: Tue, 14 Jul 2020 11:25:50 +0000
Message-ID: <93090.c658126242@nixpkgs.nixlore.dev>
In-Reply-To: <93090@nixpkgs.nixlore.dev>
References: <93090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93090#issuecomment-658126242
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, I can make a package update for you if you mean that feature will be present in the latest release... but you will have access to it at first only if you are using nixpkgs unstable.
>
> Edit: Done. Opened this pull request: #93100
> You could test it with: `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 93100"`

Thanks! AFAIK, on man page for 1.7.10 doesn't have that feature and on newer man page I can see. but maybe I was idiot, sorry, I didn't thought anything about unstable. I tried unstable sudo and it could edit symlinks by "manually" adding `%wheel  ALL=(ALL:ALL)   FOLLOW: ALL` below setenv. using security.sudo.configFile doesn't work someway.
I'm cloning repo to try latest release and I think it's good to have latest release on unstable though. I'm sorry for the trouble.
Using latest release now, I think adding on extrarule inside modules/security/sudo.nix is needed now.
