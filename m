From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: fix local privilege escalation in pkexec
Date: Wed, 26 Jan 2022 13:05:11 +0000
Message-ID: <156750.c1022178624@nixpkgs.nixlore.dev>
In-Reply-To: <156750@nixpkgs.nixlore.dev>
References: <156750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156750#issuecomment-1022178624
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can be backported to nixos-21.05?

NixOS 21.05 has reached its end-of-life around new years. That is when we stopped backporting security patches. Backporting polkit now and ignoring every security issue that affects 21.05 would provide weird security guarantees, which is why I oppose that scenario.

If you are still on NixOS 21.05 I recommend upgrading as soon as possible, in the meantime you can either disable polkit if you don't need it (`security.polkit.enable`) or use an overlay to apply this patch.
