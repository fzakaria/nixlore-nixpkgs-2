From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SpamAssassin broken due to failures when compiling rules
Date: Mon, 06 Mar 2023 08:07:15 +0000
Message-ID: <215463.c1455663270@nixpkgs.nixlore.dev>
In-Reply-To: <215463@nixpkgs.nixlore.dev>
References: <215463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215463#issuecomment-1455663270
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rule compilation seems to complete without errors for the rule `body TEST_RULE /test/` if we set `C_INCLUDE_PATH=$(nix eval --raw nixpkgs\#libxcrypt)/include`. However, of course the resulting binary is not linked against libxcrypt then. I’m not sure when Spamassassin will generate code that actually calls functions from that library.
