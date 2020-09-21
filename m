From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /sys/subsystem subdirectory not created by udev anymore since 20.03
Date: Mon, 21 Sep 2020 11:49:01 +0000
Message-ID: <98386.c696063910@nixpkgs.nixlore.dev>
In-Reply-To: <98386@nixpkgs.nixlore.dev>
References: <98386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98386#issuecomment-696063910
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind; this is me mis-understanding systemd.

Systemd doesn't create the  symlink; but instead creates a `.device` unit of said name;  Because in the `udev` rules the systemd unit is described as a path; I thouht it would show up in `/sys` too; but this assumption is false.

And as you can see in  the `udev` rules  the loopback interface (for an undocumented reason) is exempt from this behaviour and hence the device is never coming up.

This is all a bit odd. Weird systemd
