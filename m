From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup is broken when used with tpm2
Date: Wed, 20 Apr 2022 21:19:35 +0000
Message-ID: <167994.c1104465335@nixpkgs.nixlore.dev>
In-Reply-To: <167994@nixpkgs.nixlore.dev>
References: <167994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167994#issuecomment-1104465335
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a nice idea, but we should definitely ask upstream (in https://gitlab.com/cryptsetup/cryptsetup/-/issues/733) about this - they wrote:

> Using absolute path is intentional for security reasons - this code can run under root, and it should not allow load plugins from a different path than is compiled in.

If I see this correctly, by dropping the absolute PATH we'd find all systemd cryptsetup external token `.so` files (as systemd's `lib` should end up in rpath).
