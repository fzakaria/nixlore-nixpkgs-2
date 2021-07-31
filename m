From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/squid: statically validate config using 'squid -k parse'
Date: Sat, 31 Jul 2021 12:12:27 +0000
Message-ID: <132058.c890339381@nixpkgs.nixlore.dev>
In-Reply-To: <132058@nixpkgs.nixlore.dev>
References: <132058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132058#issuecomment-890339381
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks you for your PR. I very much support build-time configuration checks :)
As far as I can tell, the squid configuration file is allowed to contain
`include /i/am/not/in/the/sandbox`
and I suspect that in this case the configuration check fails. So there should be an option to disable this check. The default value could be `pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform` because one cannot check syntax when cross compiling.
