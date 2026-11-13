From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: avoid rebuilding for extpack; fix VBoxVolInfo and VBoxDxVk
Date: Fri, 13 Nov 2026 14:41:41 +0000
Message-ID: <579213.rc4564644501@nixpkgs.nixlore.dev>
In-Reply-To: <579213.patch.787625c09431@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev> <579213.patch.787625c09431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213#discussion_r4564644501
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113144141.EmBchzb_9VQ5uvXxXVY_0tGLQD7HXkz9zw2eSJSkzQU@z>

> diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
> @@ -156,6 +155,7 @@ in
>              message = "VirtualBox KVM only supports standard NAT networking for VMs. Please turn off virtualisation.virtualbox.host.addNetworkInterface.";
>            }
>          ];
> +        virtualisation.virtualbox.host.enableHardening = lib.mkDefault false;

The option itself has `default=true;`, also in its documentation. Should we change that instead? Or at least document that the default dependso on `enableHardening`?
