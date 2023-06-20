From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Tue, 20 Jun 2023 17:53:56 +0000
Message-ID: <232679.c1599255002@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1599255002
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this, the service times-out after 1min.

I also use `systemService = false;`, my goal is to get NixOS to open the firewall, but manage the service via HM.

My config is:
```nix
{
    services.syncthing = {
      enable = true;
      openDefaultPorts = true;

      # Use HM's service instead
      systemService = false;
    };
}
```

Could we make `systemService = false;` also disable `syncthing-init.service`?
