From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd overrideStrategy clobbers $PATH
Date: Sat, 04 Mar 2023 21:15:46 +0000
Message-ID: <219013.c1454885463@nixpkgs.nixlore.dev>
In-Reply-To: <219013@nixpkgs.nixlore.dev>
References: <219013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219013#issuecomment-1454885463
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems systemd do not allow to extend environment variables. So, we should avoid setting path per default in case of a dropin. The default is set here:
https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/systemd-lib.nix#L317
