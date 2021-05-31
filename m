From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixFlakes fails to build on aarch64-darwin
Date: Mon, 31 May 2021 01:24:35 +0000
Message-ID: <124814.c851107194@nixpkgs.nixlore.dev>
In-Reply-To: <124814@nixpkgs.nixlore.dev>
References: <124814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124814#issuecomment-851107194
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it's a bootstraping issue in a sense, with the fix here https://github.com/NixOS/nixpkgs/pull/125004 I removed all docs build and all check (from both pkgs/tools/package-management/nix/default.nix and nix repo itself), built, then I had arm64 binary of nix, then I reverted all the changes, built again, then it built fine. It seems undo-able to build arm64 binaries in general using x86_64, for now.
