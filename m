From: "Occhioverde" <Occhioverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RustDesk build panics at "could not find system library 'xi'"
Date: Thu, 27 Oct 2022 17:56:08 +0000
Message-ID: <197977.c1293876755@nixpkgs.nixlore.dev>
In-Reply-To: <197977@nixpkgs.nixlore.dev>
References: <197977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197977#issuecomment-1293876755
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try `sudo nix store repair /nix/store/zxld20wh65ca5aazxv3hwzm3saqskr4a-libXi-1.8-dev` and on any other paths causing issues.

This seems to have solved the issue!

From what I understand, some paths in the Nix Store became corrupted as a result of an unexpected shutdown that occurred during a download, causing the problem I encountered.

In order to avoid issues with other derivations I ran `sudo nix-store --verify --check-contents --repair` to repair my entire store, so now everything should be good.

In the future I will check for corruptions before opening a ticket.

Thank you very much for your help!
