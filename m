From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: init at version 0.1.21
Date: Thu, 06 Apr 2023 18:17:41 +0000
Message-ID: <221090.c1499446740@nixpkgs.nixlore.dev>
In-Reply-To: <221090@nixpkgs.nixlore.dev>
References: <221090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221090#issuecomment-1499446740
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch!

I was trying to build the package:
```shell
nix build .#nodePackages.github-copilot-cli --impure                                                                                                                                                                                                                                                                                                                                                                                                                                                   
error: flake 'git+file:///NixPkgs' does not provide attribute 'packages.aarch64-darwin.nodePackages.github-copilot-cli', 'legacyPackages.aarch64-darwin.nodePackages.github-copilot-cli' or 'nodePackages.github-copilot-cli'
```

Then I tried:
```shell
nix build .#nodePackages."@githubnext/github-copilot-cli" --impure
```

It produced:
```shell
result -> /nix/store/sa1xnbq2pj2085y70mcr23kzr6r1iwk1-_at_githubnext_slash_github-copilot-cli-0.1.21
```

So probably you'll need to reference the package with `unstable.nodePackages."@githubnext/github-copilot-cli"`.
