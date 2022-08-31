From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix installer updates shell profiles for the wrong user
Date: Wed, 31 Aug 2022 20:18:36 +0000
Message-ID: <189043.c1233380265@nixpkgs.nixlore.dev>
In-Reply-To: <189043@nixpkgs.nixlore.dev>
References: <189043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189043#issuecomment-1233380265
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha, that's exactly where i was suspecting, since it's the only [obvious spot](https://github.com/NixOS/nix/blob/master/scripts/install-multi-user.sh#L812-L813) where a low-level nix command is being invoked without the `HOME="$ROOT_HOME"` guard [like this](https://github.com/NixOS/nix/blob/master/scripts/install-multi-user.sh#L868-L869)

Thanks for confirming :)

The message should innocuous in this case, as `$HOME` (and values derived from it, like profile locations) aren't relevant to this operation.  The simplest thing to do here is to add the `HOME` guard to the script for this operation in the same way it's done elsewhere.  I'll submit a PR for this.
