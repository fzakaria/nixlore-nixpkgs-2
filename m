From: "alejandro-angulo" <alejandro-angulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Sun, 26 Mar 2023 15:48:55 +0000
Message-ID: <158025.c1484137464@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1484137464
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this too and setting `security.pam.services.swaylock = {}` like @coreyoconnor suggested worked :tada: 

Should this be introduced to the `security,pam` module? I see something similar is already being done for a few other programs https://github.com/NixOS/nixpkgs/blob/d10e69c86bcd415f5c4347d3c6b981241e913465/nixos/modules/security/pam.nix#L1281-L1286 but there's a comment which makes me feel like we don't want to keep doing that.

This works when enabling `programs.sway` because this is set in the nix file https://github.com/NixOS/nixpkgs/blob/d10e69c86bcd415f5c4347d3c6b981241e913465/nixos/modules/programs/sway.nix#L151

Should there instead be a new `programs.swaylock` module that creates the pam service?

I'd be happy to create a PR for this, but I'm not sure what the best way to handle this might be.
