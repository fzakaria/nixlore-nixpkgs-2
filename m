From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Reexec when using flakes
Date: Wed, 30 Mar 2022 15:38:25 +0000
Message-ID: <153981.c1083302439@nixpkgs.nixlore.dev>
In-Reply-To: <153981@nixpkgs.nixlore.dev>
References: <153981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153981#issuecomment-1083302439
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. The breakage manifest in that it tries to build nixos-rebuild for x86_64-linux (since it uses the nixos-rebuild of the target host), but this doesn't build on darwin. The exact error message is
```
error: a 'x86_64-linux' with features {} is required to build '/nix/store/yq1xkqyhb6qh9z4j1bw7b9kdfb0qai2z-nixos-rebuild.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
```
