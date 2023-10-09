From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh*: 9.4p1 -> 9.5p1
Date: Mon, 09 Oct 2023 18:47:54 +0000
Message-ID: <259051.c1753485822@nixpkgs.nixlore.dev>
In-Reply-To: <259051@nixpkgs.nixlore.dev>
References: <259051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259051#issuecomment-1753485822
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 The test script waits for the `sshd` unit only on the `server` machine[^1], when it should probably wait on the other machines too (with a timeout). `server_lazy` and `server_localhost_only_lazy` should wait for the `sshd.socket` unit.

Maybe that would improve things, going to prepare a PR shortly.

[^1]: https://github.com/NixOS/nixpkgs/blob/e515dce8924197fceb090d9ba46cbb926a5784eb/nixos/tests/openssh.nix#L93
