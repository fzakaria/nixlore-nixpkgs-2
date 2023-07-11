From: "johannes-gehrs" <johannes-gehrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jsonnet on darwin-aarch64
Date: Tue, 11 Jul 2023 20:43:43 +0000
Message-ID: <239912.c1631483845@nixpkgs.nixlore.dev>
In-Reply-To: <239912@nixpkgs.nixlore.dev>
References: <239912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239912#issuecomment-1631483845
X-GitHub-Login: johannes-gehrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this issue. We worked around this in our own overlay by reverting to the last known (to us) NixPkgs version `0cb867999eec4085e1c9ca61c09b72261fa63bb4` for the Jsonnet package only (i.e. we overlayed the derivation with one that is basically [this file](https://raw.githubusercontent.com/NixOS/nixpkgs/0cb867999eec4085e1c9ca61c09b72261fa63bb4/pkgs/development/compilers/jsonnet/default.nix). No idea what exactly causes the problem, though.
