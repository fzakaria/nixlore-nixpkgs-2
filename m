From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vsmartcard-vpcd, vsmartcard-pcsc-relay: init at 0.9-unstable-2025-01-25, nixos/vsmartcard-vpcd: init
Date: Mon, 26 Feb 2024 10:32:21 +0000
Message-ID: <194957.c1963796242@nixpkgs.nixlore.dev>
In-Reply-To: <194957@nixpkgs.nixlore.dev>
References: <194957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194957#issuecomment-1963796242
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as for the configuration of pcscd, would it be preferable to provide configuration options instead of the `readerConfig` fragment? E.g.: (see also https://frankmorgner.github.io/vsmartcard/virtualsmartcard/README.html#configuring-vpcd-on-unix)

```
services.pcscd = {
  enable = true;
  vpcd = {
    enable = true;
    port = 35963;
    hostname = "/dev/null";
  };
  ...
};
```

The service definition would then generate and append the configuration to `readerConfig`, and ensure the `vcpd`  package is loaded.
