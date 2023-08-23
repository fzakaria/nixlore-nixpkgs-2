From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hddfancontrol: init at 1.5.1 (plus nixos module)
Date: Wed, 23 Aug 2023 17:03:16 +0000
Message-ID: <239801.c1690321694@nixpkgs.nixlore.dev>
In-Reply-To: <239801@nixpkgs.nixlore.dev>
References: <239801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239801#issuecomment-1690321694
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~It would also be nice to have a small test that verifies that the service can run at all~
> 
> Edit: Just read your initial comment. I think that while a proper test would be nice, a "can the service even run" test is probably sufficient for now. There's no custom systemd hardening that could keep the service from accessing what it needs, and any errors with reading temperature would probably either be due to misconfiguration, upstream errors or QEMU stuff.

I figured out a way to write a nixos test to verify basic functionality.  The daemon fails to fully start up, but with some fake /sys/class/hwmon interfaces we can verify that it gets as far as setting fan speeds to 100% before it bails out.

I think I've addressed your other code review comments as well, thank you for the feedback.
