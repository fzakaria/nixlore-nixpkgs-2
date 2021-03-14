From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi_new: fix build & rename to rtw88
Date: Sun, 14 Mar 2021 19:35:40 +0000
Message-ID: <116292.c798966152@nixpkgs.nixlore.dev>
In-Reply-To: <116292@nixpkgs.nixlore.dev>
References: <116292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116292#issuecomment-798966152
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Applying the suggestions makes `nix build -f linuxPackages_latest.rtlwifi_new` fail with: `attribute [...] not found`.

Kernel modules are defined inside the `linuxPackagesFor` function, there's a comment explaining this: https://github.com/NixOS/nixpkgs/blob/e3e59d4ab7b9e353d1762100dfeafff66a4118ee/pkgs/top-level/all-packages.nix#L19489-L19493
I've also added a comment to aliases.nix explaining why the alias is in `all-packages.nix`.
