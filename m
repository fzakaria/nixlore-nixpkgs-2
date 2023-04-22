From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Sat, 22 Apr 2023 16:19:43 +0000
Message-ID: <227420.rc1174434538@nixpkgs.nixlore.dev>
In-Reply-To: <227420.patch.dc71f104174b@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.patch.dc71f104174b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1174434538
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix

For the record: without autoPatchelf there are still several "not found"s, https://gist.github.com/SomeoneSerge/4372082e186d93ef50c3559a56429056

I guess this is where the original derivation relies on `torch` being loaded before `torchvision`.
We should replace this with autoPatchelf, but since we haven't touched `postFixup` in this expression yet, and since it apparently works anyway, we can do it later in a separate PR (if ever)
