From: "frafra" <frafra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `libnss_sss.so.2` where needed.
Date: Thu, 28 Nov 2024 17:25:19 +0000
Message-ID: <230110.c2506552135@nixpkgs.nixlore.dev>
In-Reply-To: <230110@nixpkgs.nixlore.dev>
References: <230110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230110#issuecomment-2506552135
X-GitHub-Login: frafra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `sssd` to my `shell.nix` and set `LD_LIBRARY_PATH = "$LD_LIBRARY_PATH:${pkgs.sssd}/lib` which solved the problem on my system: Ubuntu 22.04, authentication via LDAP, nix 24.05.

I do not like this solution because `shell.nix` should not contain bits that are related to a specific host, but that is better than nothing.
