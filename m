From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ksm: rewrite using systemd-tmpfiles
Date: Fri, 26 Feb 2021 16:45:01 +0000
Message-ID: <114464.c786760837@nixpkgs.nixlore.dev>
In-Reply-To: <114464@nixpkgs.nixlore.dev>
References: <114464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114464#issuecomment-786760837
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would moving this to `tmpfiles` fix the problem? This seems to be a script writing to `/sys`, possibly requiring these files to be present (and underlying hardware to be appropriately initialized), hence the dependency on udevadm-settle.

Nothing guarantees systemd-tmpfiles runs "late enough" for this to has happened.

Can this be some udev rule instead?
