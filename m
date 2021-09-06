From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Mon, 06 Sep 2021 00:44:15 +0000
Message-ID: <127790.c913260639@nixpkgs.nixlore.dev>
In-Reply-To: <127790@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#issuecomment-913260639
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo,  @bcdarwin, I have been attempting to retest the changes in this PR, particularly the last code comment made: https://github.com/NixOS/nixpkgs/pull/127790#discussion_r699067271, but my question is: Should the `nix-shell generate-shell.nix` be made pure?

My version of NixOS is out of date, I haven't had a chance to update recently.  When `generate-r-packages.R` attempts to call `nix-hash` it fails because of a mismatch between GLIBC versions. 
```
nix-hash: /nix/store/sbbifs2ykc05inws26203h0xwcadnf0l-glibc-2.32-46/lib/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/di1fqpncmjbjgvghqr6y4sqsrdi2653k-gfortran-9.3.0-lib/lib/libstdc++.so.6)
```
If I add `-pure` and call `nix-shell -pure generate-shell.nix` then SSL calls fail due to missing certificates, not surprising since the shell only pulls in R.

The quick fix is for me to update to the latest nixos-unstable, but I am able to put in a bit more time to get the shell working anywhere. Would it make a difference for others?
