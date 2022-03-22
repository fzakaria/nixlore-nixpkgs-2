From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Tue, 22 Mar 2022 11:49:33 +0000
Message-ID: <152113.c1075079408@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1075079408
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully activated Resolve Studio now.

The problem is that Resolve tries to create its license file in the Nix store, which is owned by root and read-only, and this operation fails. I am not sure what a good solution is? I did a nasty workaround of `chown` and `chmod` directly on the Resolve store path.

Since the license activation is stored in the Nix store (and not in `$HOME/.local/share/DavinciResolve` with the rest of the state) I am concerned that I might have to re-activate every time I run the Nix derivation. The license only entitled me to two activations. We will see...
