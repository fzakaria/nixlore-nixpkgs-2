From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: allow for empty/unmanaged configs
Date: Thu, 03 Nov 2022 02:11:00 +0000
Message-ID: <198691.c1301566616@nixpkgs.nixlore.dev>
In-Reply-To: <198691@nixpkgs.nixlore.dev>
References: <198691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198691#issuecomment-1301566616
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, just to be clear, this returns the behavior that a 22.05 user would expect in their config (assuming all they did was enable the service), as the commit that broke this configuration was 1526a1b04145ba66e10127c7d6f0ef1a3d30cfcd, because [this condition](https://github.com/NixOS/nixpkgs/blob/1526a1b04145ba66e10127c7d6f0ef1a3d30cfcd/nixos/modules/services/networking/adguardhome.nix#L131) could never be true (since `settings` is now a submodule with default values), right?
