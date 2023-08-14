From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Mon, 14 Aug 2023 10:06:36 +0000
Message-ID: <239450.c1677044619@nixpkgs.nixlore.dev>
In-Reply-To: <239450@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1677044619
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed a problem: the wrapper ends up in `$out/bin/wrapper.sh`, but that means it will end up polluting $PATH. A simple workaround could be to rename it to `.wrapper.sh`. But it could be nice to use writeShellScript instead. It would also spare us of the shebang. I just fear that there might be a problem at line 7 of `wrapper.sh` with "${REQUIRED_FILES[@]}", which might be expanded by nix ? I suck at bash so would need your advice here.
