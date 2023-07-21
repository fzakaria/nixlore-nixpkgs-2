From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails if /mnt is not empty
Date: Fri, 21 Jul 2023 10:24:40 +0000
Message-ID: <244643.c1645357638@nixpkgs.nixlore.dev>
In-Reply-To: <244643@nixpkgs.nixlore.dev>
References: <244643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244643#issuecomment-1645357638
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that the culprit could be [this](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-install.sh#L209) line

Yeah, it's certainly that.

> and probably rmdir should be replaced by rm -r

I don't really agree. The installer should not be removing files it didn't create in the first place: there's a potential for disaster doing this.

Anyway, It seems that you started with a non-empty /mnt/mnt, NixOS was installed (?) and you're left with /mnt/mnt as it was before. What's the issue?
