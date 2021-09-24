From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neworking.defaultGateway6 is not stateful across reboots
Date: Fri, 24 Sep 2021 22:20:29 +0000
Message-ID: <138838.c926949090@nixpkgs.nixlore.dev>
In-Reply-To: <138838@nixpkgs.nixlore.dev>
References: <138838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138838#issuecomment-926949090
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `network-setup.service` should set it on boot 
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/network-interfaces-scripted.nix#L91

does the entry get made if you restart the service manually `sudo systemctl restart network-setup.service`

and check the status of the service before and after `systemctl status network-setup.service`
