From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hardware.i2c.enable` incorrectly uses systemd's "uaccess" udev tag
Date: Sun, 15 Jan 2023 10:29:26 +0000
Message-ID: <210856.c1383113813@nixpkgs.nixlore.dev>
In-Reply-To: <210856@nixpkgs.nixlore.dev>
References: <210856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210856#issuecomment-1383113813
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  However, this use of the uaccess tag is ineffective

Looks like it, I think I've never noticed because I forgot to remove my user from the i2c group.

>  I checked other parts of nixpkgs and in a lot of cases it seems like mkDerivation is being used for some reason.

I have no idea,  there may be some cargo culting. The implementation of `udev.extraRules` is in fact identical to what you propose here and it seems entirely correct to me.

I'd say go for a pull request, I'll review it.
