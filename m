From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-evdev: init at unstable-2022-01-14
Date: Wed, 27 Apr 2022 22:55:46 +0000
Message-ID: <163226.c1111556810@nixpkgs.nixlore.dev>
In-Reply-To: <163226@nixpkgs.nixlore.dev>
References: <163226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163226#issuecomment-1111556810
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @pennae.  I implemented the config file changes you recommended and fixed the doc strings.

* root: the script needs to write to /dev/uinput, which is root:root 600.  Let me know if there's a way to do this without root.
* fetchurl: I wasn't sure how to get this to work without putting the rules in their own package.  `services.udev.packages` seems to want a directory with an `$out/lib/udev/rules.d/` structure.  Can you sketch out what you mean?
