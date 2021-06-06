From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests/plotinus, or NixOS environment variables can not be merged
Date: Sun, 06 Jun 2021 16:46:13 +0000
Message-ID: <122244.c855427379@nixpkgs.nixlore.dev>
In-Reply-To: <122244@nixpkgs.nixlore.dev>
References: <122244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122244#issuecomment-855427379
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that `environment.sessionVariables` are stringified:

https://github.com/NixOS/nixpkgs/blob/aa24e64564497ad7050b05c426a6b60db069a2a3/nixos/modules/config/system-environment.nix#L36

so when it gets passed to `environment.variables`, it will conflict

https://github.com/NixOS/nixpkgs/blob/aa24e64564497ad7050b05c426a6b60db069a2a3/nixos/modules/config/shells-environment.nix#L166

(The conflicting value comes from https://github.com/NixOS/nixpkgs/blob/6d1934ae67198fda888f01d1642d8bd3cbe14bbb/nixos/modules/services/x11/display-managers/default.nix#L486-L488 but it does not really matter.)
