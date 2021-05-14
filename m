From: "Tchekda" <Tchekda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable wg-quick service at startup.
Date: Fri, 14 May 2021 12:34:52 +0000
Message-ID: <122910.c841215484@nixpkgs.nixlore.dev>
In-Reply-To: <122910@nixpkgs.nixlore.dev>
References: <122910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122910#issuecomment-841215484
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use `systemctl stop wg-quick.service` to stop the service and use `systemd.services.wg-quick-wg0.wantedBy = lib.mkForce [ ];` to disable it.
> 
> The imperative `systemctl disable wg-quick.service` will not work because `/etc/systemd/system` is a symlink into the read-only Nix store. Essentially you cannot use stateful systemd service configuration on NixOS. Instead you have to configure services in `configuration.nix`. That is a deliberate design decision.

Hi, thank you for your answer. 

Effectively the service was stopped at my startup, so it worked. 

Sorry for the dumb question. Closing this issue...

PS : Will maybe do a PR to add an option to the module, but later
