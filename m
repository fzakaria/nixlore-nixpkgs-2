From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostmux: init at 1.4.0
Date: Sun, 06 Aug 2023 14:00:08 +0000
Message-ID: <247328.c1666869967@nixpkgs.nixlore.dev>
In-Reply-To: <247328@nixpkgs.nixlore.dev>
References: <247328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247328#issuecomment-1666869967
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you still need to patch the script.
You can try out `nix-shell -E 'with import /path/to/your/nixpkgs { }; mkShell { buildInputs = [ hostmux ]; }' --pure`. The `--pure` makes sure that there are no other environment variables "polluting" your shell (such as a pre-populated PATH).
Running hostmux in that shell should fail. 
EDIT: just saw that you already added the patching
