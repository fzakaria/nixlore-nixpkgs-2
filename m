From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonotic: fix a couple of bugs
Date: Wed, 10 Jun 2020 07:34:10 +0000
Message-ID: <90019.c641793054@nixpkgs.nixlore.dev>
In-Reply-To: <90019@nixpkgs.nixlore.dev>
References: <90019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90019#issuecomment-641793054
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that command builds the d0_blind_id library which is needed for player UIDs to work. Additionally the public key key_0.d0pk needs to be copied over to the right location during install.

There is also the quakeC (gmqcc) compiler shipped with the source which needs to be built, too, for the quakeC code to be built from source. For that to succeed the shebang in source/qcsrc/tools/qcc.sh needs to be patched and the PATH set during the buildPhase.

Like I said. I can take the time later tonight to move all the fixes over to the original xonotic derivation.
