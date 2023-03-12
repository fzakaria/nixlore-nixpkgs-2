From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd.secrets of previous generations prevent to switch to new generation
Date: Sun, 12 Mar 2023 18:53:32 +0000
Message-ID: <114594.c1465272776@nixpkgs.nixlore.dev>
In-Reply-To: <114594@nixpkgs.nixlore.dev>
References: <114594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114594#issuecomment-1465272776
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/209156 does not fully fix this issue: renaming a secret prevents running nixos-rebuild as long as there are still generations that reference it. However if the secret is lost then there is no way we can reconstruct a sensible initird, so I think the workaround of `touch`ing the lost file is good enough.
