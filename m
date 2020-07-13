From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: use udev rules from $lib if present, otherwise $out
Date: Mon, 13 Jul 2020 16:50:34 +0000
Message-ID: <93006.c657671738@nixpkgs.nixlore.dev>
In-Reply-To: <93006@nixpkgs.nixlore.dev>
References: <93006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93006#issuecomment-657671738
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a discussion on `#nixos`, it was proposed to fail building the nixos configuration if you try to assign a package (output) to `services.udev.packages` that doesn't expose anything in `{etc,lib}/udev/rules.d` (and handle `tmpfiles` and `systemd.packages` in a similar fashion). That way, moving around outputs to a more consistent layout would become less scary, as we don't accidentially silently miss and drop units or udev rules.
