From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Tue, 19 Oct 2021 20:13:55 +0000
Message-ID: <100057.c947070317@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-947070317
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015
> I believe this regressed the clock widget of plasma on Xorg.

I fixed the clock widget issue by adding `programs.zsh.enable = true` in my system configuration since I'm using zsh as default shell but it's configured by home-manager instead of system configuration. It seems your default shell should be enabled in system so that `sddm` can successfully initialized you environments under wayland.
Please open a terminal under graphical session and check if you have `__NIXOS_SET_ENVIRONMENT_DONE` set. If not, please ensure your shell is enabled by `programs.<shell_name>.enable`.
