From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vsmartcard-vpcd, vsmartcard-pcsc-relay: init at 0.9-unstable-2025-01-25, nixos/vsmartcard-vpcd: init
Date: Tue, 09 Jul 2024 09:39:53 +0000
Message-ID: <194957.c2217173316@nixpkgs.nixlore.dev>
In-Reply-To: <194957@nixpkgs.nixlore.dev>
References: <194957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194957#issuecomment-2217173316
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I have implemented all of your suggestions, thank you!

I have also added a service module definition to make configuring the PCSC driver (with the default options) just a simple matter of 
```
services.vsmartcard-vpcd = {
  enable = true;
};
```
The options `port` and `hostname` are exposed as well.

The `services.pcscd` option `readerConfig` was upgraded to a list `readerConfigs`, to allow collection of config fragments from multiple sources. The old option was marked as deprecated but continues to work.
