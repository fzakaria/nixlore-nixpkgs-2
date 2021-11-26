From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: init at 1.4
Date: Fri, 26 Nov 2021 23:36:34 +0000
Message-ID: <146623.c980467994@nixpkgs.nixlore.dev>
In-Reply-To: <146623@nixpkgs.nixlore.dev>
References: <146623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146623#issuecomment-980467994
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the monero service change and kept the p2pool addition. I have an overlay [available here](https://github.com/nixosbrasil/nix-monero) with the needed monero version if one wants to use p2pool. The following code is needed to run it.

```nix
services.monero = {
  enable = true;
  extraConfig = ''
    zmq-pub=tcp://127.0.0.1:18083
    disable-dns-checkpoints=1
  '';
};
```

I'll do some tests with the monero mining community and improve the UX of this service.
