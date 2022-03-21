From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Mon, 21 Mar 2022 17:30:17 +0000
Message-ID: <155517.c1074206016@nixpkgs.nixlore.dev>
In-Reply-To: <155517@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1074206016
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for 1, imagine a system with multiple host keys (as usually happens) and a user who wants to list them all. we forgot about that too during review because ed25519 has become so ubiquitous, but the use case is there. more complicated setups could also be possible, eg a pacemaker system where each node has its own unique host key but failover from one to the other doesn't change the hostname.
```nix
programs.ssh.knownHosts = {
  host = {
    publicKey = "<main ed25519 key>";
  };
  "host/secondary" = {
    hostNames = [ "host" ];
    publicKey = "<secondary ed25519 key>";
  };
};
```
