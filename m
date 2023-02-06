From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writeScript: line 2: syntax error near unexpected token `$1', but when running it directly it works fine
Date: Mon, 06 Feb 2023 08:32:50 +0000
Message-ID: <214848.c1418699206@nixpkgs.nixlore.dev>
In-Reply-To: <214848@nixpkgs.nixlore.dev>
References: <214848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214848#issuecomment-1418699206
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please use `writeScriptBin` instead. that'll work nicely with buildEnv, systemPackages and others, and you can pull it into a nix-shell or other derivation without things breaking due to a lone executable file being interpreted as being a setup hook and thus sourced as a bash script.
