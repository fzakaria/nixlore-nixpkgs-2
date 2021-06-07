From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkexec` always fails (exit code 127)
Date: Mon, 07 Jun 2021 00:53:13 +0000
Message-ID: <126026.c855502490@nixpkgs.nixlore.dev>
In-Reply-To: <126026@nixpkgs.nixlore.dev>
References: <126026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126026#issuecomment-855502490
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about the shells issue but running `pkexec` from the Nix package will not work since it requires setuid. You will always have to use it from PATH:

https://github.com/NixOS/nixpkgs/blob/db6597edf4c6148b9c6dd9b34de816a4930ef8de/nixos/modules/security/polkit.nix#L85-L88
