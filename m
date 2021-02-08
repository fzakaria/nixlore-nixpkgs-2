From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc10: build is not deterministic
Date: Mon, 08 Feb 2021 10:41:49 +0000
Message-ID: <108475.c775049789@nixpkgs.nixlore.dev>
In-Reply-To: <108475@nixpkgs.nixlore.dev>
References: <108475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108475#issuecomment-775049789
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce:

    export GCC10WRAPPED=$(nix-instantiate '<nixpkgs>' -A gcc10)
    export GCC10=/$(nix-store -q --tree $GCC10WRAPPED | grep gcc-10.2.0.drv | cut -d "/" -f 2- | grep "\.\.\." | sort | uniq | cut -d " " -f 1)
    nix-build $GCC10 --check --keep-failed
