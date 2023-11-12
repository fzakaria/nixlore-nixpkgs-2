From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: ignore redundant fallbackToPassword (systemd-initrd)
Date: Sun, 12 Nov 2023 04:43:52 +0000
Message-ID: <195758.c1807001387@nixpkgs.nixlore.dev>
In-Reply-To: <195758@nixpkgs.nixlore.dev>
References: <195758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195758#issuecomment-1807001387
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can this even be done?

@colemickens Do you mean is it possible to check whether an option is set at all? Yes; we did it for `reusePassphrases`: https://github.com/NixOS/nixpkgs/blob/b07a29c8fc41bed7e24c3092eb5c55b0e594f03c/nixos/modules/system/boot/luksroot.nix#L958-L960

The only problem with implementing the option in terms of `headless` is that I don't know what the right default for that should be. If the default is to not enable `headless`, then that's the opposite of the current default for scripted initrd.
