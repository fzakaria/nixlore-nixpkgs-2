From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plank: gsettings schema not installed
Date: Fri, 18 Jun 2021 00:58:02 +0000
Message-ID: <126212.c863654782@nixpkgs.nixlore.dev>
In-Reply-To: <126212@nixpkgs.nixlore.dev>
References: <126212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126212#issuecomment-863654782
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround:
`services.xserver.desktopManager.gnome.sessionPath = [ pkgs.plank ];`
But as stated in option description this is a last resort solution:

>  Note that this should be a last resort; patching the package is preferred

So I think we need a patch for a derivation.

And bamf service should be enabled for things like dash-to-plank extension:
`services.bamf.enable = true;`
