From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-explore: init at 0.7.1
Date: Sun, 30 Jul 2023 19:47:29 +0000
Message-ID: <246227.c1657250959@nixpkgs.nixlore.dev>
In-Reply-To: <246227@nixpkgs.nixlore.dev>
References: <246227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246227#issuecomment-1657250959
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that running the tests requires the network to be enabled.

Since tests are in a sandbox, they can't access the network.

Therefore, I would suggest to disable them by adding:

```nix
  doCheck = false;
```

Just after the `vendorHash` attribute.
