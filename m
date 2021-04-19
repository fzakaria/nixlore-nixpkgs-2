From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TLP defaults to `powersave` scheduler, which results in terrible performance on recent kernels
Date: Mon, 19 Apr 2021 19:39:34 +0000
Message-ID: <119746.c822733598@nixpkgs.nixlore.dev>
In-Reply-To: <119746@nixpkgs.nixlore.dev>
References: <119746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119746#issuecomment-822733598
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already override the default if `config.powerManagement.cpuFreqGovernor` is set (#94064):

https://github.com/NixOS/nixpkgs/blob/4216cf5aee04260b8433cc8bd6eecaee8ed1e687/nixos/modules/services/hardware/tlp.nix#L74-L84

which it is if you ran `nixos-generate-config.pl` in 17.03 or later (#21423):

https://github.com/NixOS/nixpkgs/blob/44fa00a5b8e2895247b61a635f96ba95e6dd91c5/nixos/modules/installer/tools/nixos-generate-config.pl#L95-L107
