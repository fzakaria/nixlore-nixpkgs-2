From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tpm2: fix unconfigured fapi-config.json
Date: Sun, 09 Jul 2023 17:05:38 +0000
Message-ID: <240800.c1627774274@nixpkgs.nixlore.dev>
In-Reply-To: <240800@nixpkgs.nixlore.dev>
References: <240800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240800#issuecomment-1627774274
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the nix package doesn't check the default `/etc/tpm2-tss/fapi-config.json`; it checks that path in the package's store directory. So either the package needs to be patched or we need to set `TSS2_FAPICONF`.
