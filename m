From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID sandbox helper breaks packages in Single User Installation
Date: Tue, 04 May 2021 15:19:35 +0000
Message-ID: <121694.c832025192@nixpkgs.nixlore.dev>
In-Reply-To: <121694@nixpkgs.nixlore.dev>
References: <121694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121694#issuecomment-832025192
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, that's strange. IIRC it should only be used as a fallback so I assume you're on a system with user namespaces disabled (on Debian based system there's `sysctl kernel.unprivileged_userns_clone`).

Personally I'd like to drop the legacy/deprecated SUID sandbox helper binary entirely but AFAIK it would still break some NixOS setups (e.g. for users of a hardened kernel).

Anyway, there are probably three options but all come with security implications:
- `sysctl -w kernel.unprivileged_userns_clone=1`
- Setting `CHROME_DEVEL_SANDBOX` (needs changes in Nixpkgs, s. below)
- ~~Using `--no-sandbox`~~ - But I wouldn't recommend that... :D

The sandboxing can be verified via `chrome://sandbox/`.

As for the Nixpkgs packaging: We should likely remove the following two lines:

https://github.com/NixOS/nixpkgs/blob/2b76957b3954318904d1cacd0bff9d16bba9169c/pkgs/applications/networking/browsers/chromium/default.nix#L180-L181

That always refers to a Nix store path so I think this fallback should never actually work.
