From: "puhsu" <puhsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish shell installed with nix error at startup: "Runtime path not available."
Date: Sat, 05 Aug 2023 15:01:27 +0000
Message-ID: <247228.c1666528422@nixpkgs.nixlore.dev>
In-Reply-To: <247228@nixpkgs.nixlore.dev>
References: <247228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247228#issuecomment-1666528422
X-GitHub-Login: puhsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no `/tmp/fish`, and the `XDG_RUNTIME_DIR` is not set. 

Running the `XDG_RUNTIME_DIR=$(mktemp -d) fish` runs fine, no error (thanks for the ok fix!). And the `/tmp`on my machine indeed has rwx on both group and others. 

Why the env var fixes this though?
