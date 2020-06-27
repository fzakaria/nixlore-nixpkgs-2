From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup tries to update itself and fails with error: Read-only file system
Date: Sat, 27 Jun 2020 20:46:41 +0000
Message-ID: <91191.c650623939@nixpkgs.nixlore.dev>
In-Reply-To: <91191@nixpkgs.nixlore.dev>
References: <91191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91191#issuecomment-650623939
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it, it’s a packaging error, `cargo test` is run without features and overwrites the previously compiled binaries.
I made a fix in #91689.
