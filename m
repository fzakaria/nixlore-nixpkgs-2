From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-vscode-marketplace, nix-prefetch-openvsx: init at 0.1.0
Date: Sat, 18 Mar 2023 11:47:18 +0000
Message-ID: <161369.c1474823979@nixpkgs.nixlore.dev>
In-Reply-To: <161369@nixpkgs.nixlore.dev>
References: <161369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161369#issuecomment-1474823979
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I'm a bit frustrated about the Bash behavior to drop `set -e` property for functions / sub-commands used after `if` or before `&&` or `||`. This disables the `query_vsix_hash` part in `query_vsix_hash || compute_vsix_hash` from failing as early as possible and brings a series of error messages when hash querying doesn't work on the Open-VSX instance before printing the result.

This Bash behavior is documented here: https://www.gnu.org/software/bash/manual/html_node/The-Set-Builtin.html
The maintainer said in the mailing list that they cannot change it without breaking backward compatibility.

It seems that we can only solve it by switching to another programming language or framework (`Makfile` or [`Justfile`]()), or by trying to return as quickly as possible when failed or even avoid this sort of error handling as a whole.
