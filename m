From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synapse: doc: suggest LoadCredential before nixops/sops
Date: Tue, 10 Oct 2023 21:40:54 +0000
Message-ID: <260212.c1756308581@nixpkgs.nixlore.dev>
In-Reply-To: <260212@nixpkgs.nixlore.dev>
References: <260212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260212#issuecomment-1756308581
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, by reading the code, I think the path `/run/credentials/matrix-synapse.service/matrix-shared-secret` should remain hardcoded instead of using `${CREDENTIALS_DIRECTORY}`, because it is used in the shell script [`matrix-synapse-register_new_matrix_user`](https://github.com/NixOS/nixpkgs/blob/a68655c5eb93bc593f23a16b64a63edf9d2d9d21/nixos/modules/services/matrix/synapse.nix#L43), hence outside of `matrix-synapse.service`, hence without the right `CREDENTIALS_DIRECTORY` set.
