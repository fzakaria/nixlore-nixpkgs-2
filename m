From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `swapDevices` with `randomEncryption` enabled don't work if `device` contains `:` character
Date: Fri, 17 May 2024 16:09:33 +0000
Message-ID: <157269.c2117927626@nixpkgs.nixlore.dev>
In-Reply-To: <157269@nixpkgs.nixlore.dev>
References: <157269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157269#issuecomment-2117927626
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you still repro this? I couldn't repro this using `pkgs.writeShellScriptBin ":foo" ""` which should be what NixOS does internally. Pretty much any call to stdenv.mkDerivation should be passed through `sanitizeDerivationName` which should take care of issues like this.
