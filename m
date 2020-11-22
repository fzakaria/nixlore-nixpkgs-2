From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refresh instance metadata on boot
Date: Sun, 22 Nov 2020 01:11:17 +0000
Message-ID: <104456.c731661096@nixpkgs.nixlore.dev>
In-Reply-To: <104456@nixpkgs.nixlore.dev>
References: <104456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104456#issuecomment-731661096
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose this doesn't change anything about how we support NixOps, right? If there was userdata for a nixops-managed host, this has the same semantics -- just it'd fetch newer metadata on boot?

Nixops will not change the ssh hostkeys even on userdata change, because the hostkey will still exists: https://github.com/NixOS/nixpkgs/blob/ae94e8923240f7ff7e82abf4783ef4318b8c4464/nixos/modules/virtualisation/ec2-data.nix#L51

I think it will still run the same amazon-init service and reapply configuration.nix userdata: https://github.com/NixOS/nixpkgs/blob/3bea94027167951474fbdf0569ce26d176260139/nixos/modules/virtualisation/amazon-init.nix#L19

Should any of this discussion be replicated in the release notes? Also, do you have any idea what might be going wrong with the docbook stuff?
