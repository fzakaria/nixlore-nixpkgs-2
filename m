From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfirewalled Elixir services potentially vulnerable to RCE due to surprising shell scripts
Date: Fri, 16 Jul 2021 03:06:23 +0000
Message-ID: <130244.c881142508@nixpkgs.nixlore.dev>
In-Reply-To: <130244@nixpkgs.nixlore.dev>
References: <130244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130244#issuecomment-881142508
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about using RELEASE_DISTRIBUTION and defaulting to `none`. It seems to me the "clearer" way to disable the distributed functionality
(https://hexdocs.pm/mix/Mix.Tasks.Release.html#module-environment-variables)
Adding a LISTEN_IP is a little less transparent. Also, I'm not sure upstream would be interested in a LISTEN_IP configuration. (I could be wrong). Since this is essentially a nix problem (because we delete the RELEASE_COOKIE), it makes sense to me to solve it here in nixpkgs.
