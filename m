From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm2-tools: tss2_provision tries to write to /nix/store/
Date: Sun, 21 May 2023 19:21:12 +0000
Message-ID: <192771.c1556267016@nixpkgs.nixlore.dev>
In-Reply-To: <192771@nixpkgs.nixlore.dev>
References: <192771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192771#issuecomment-1556267016
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found a workaround for this.

The tss2 utils are using `/nix/store/...-tpm2-tss-3.2.0/etc/tpm2-tss/fapi-config.json` for its config. This can be overridden with the TSS2_FAPICONF environment variable.

To fix the issue, set the TSS2_FAPICONF environment variable to the path to a copy of the aforementioned config file, but with "nix/store/...-tpm2-tss-3.2.0" stripped from the values of the "system_dir" and "log_dir" keys (note that "profile_dir" should keep the store path).

The package should be fixed so that it's config file works out of the box, though for now this workaround works.
