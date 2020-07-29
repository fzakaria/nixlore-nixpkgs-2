From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Wed, 29 Jul 2020 09:34:46 +0000
Message-ID: <93700.c665554863@nixpkgs.nixlore.dev>
In-Reply-To: <93700@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#issuecomment-665554863
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To use this new multi-instance config with an existing bitcoind data directory, the user would have to change from something like this:

```
  services.bitcoind = {
    enable = true;
    extraConfig = "...";
    ...
  };
```

To something like this:

```
  services.bitcoind.mainnet = {
    enable = true;
    dataDir = "/var/lib/bitcoind";
    user = "bitcoin";
    extraConfig = "...";
    ...
  };
```
The key settings are:

 *  `dataDir` - to continue using the same data directory
 *  `user` - to continue using the same user so that bitcoind maintains access to its files.
