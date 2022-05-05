From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-settings terminated by signal SIGSEGV
Date: Thu, 05 May 2022 16:02:41 +0000
Message-ID: <171361.c1118743938@nixpkgs.nixlore.dev>
In-Reply-To: <171361@nixpkgs.nixlore.dev>
References: <171361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171361#issuecomment-1118743938
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libEGL` is responsible for leading the egl vendor implementation and `nvidia-settings` should load the `libglvnd` version since it is a required dependency of the `libnvidia-gtk*` libraries.

Could you run `LD_DEBUG=libs nvidia-settings 2> ld_out.txt` and see what version of `libEGL` gets loaded?
