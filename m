From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Vagrant virtualbox image
Date: Thu, 28 Oct 2021 11:54:15 +0000
Message-ID: <101120.rc738313375@nixpkgs.nixlore.dev>
In-Reply-To: <101120.patch.b9ad54d33712@nixpkgs.nixlore.dev>
References: <101120@nixpkgs.nixlore.dev> <101120.patch.b9ad54d33712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101120#discussion_r738313375
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
> @@ -8,6 +8,12 @@
>      ./virtualbox-image.nix
>    ];
>  
> +  virtualbox.vmHasAudio = false;
> +  virtualbox.vmHasUSB = false;
> +  sound.enable = false;

I am trying to reuse my nixos configuration for the vagrant box. I had the error

```
error: The option `sound.enable' has conflicting definition values:
       - In `/nix/store/p53cz6rh27q40g9i0q98k3vfrz6lm12w-source/nixos/modules/virtualisation/vagrant-virtualbox-image.nix': false
       - In `/nix/store/p53cz6rh27q40g9i0q98k3vfrz6lm12w-source/nixos/modules/config/pulseaudio.nix': true
(use '--show-trace' to show detailed location information)
```

Is there any particular reason why we must disable audio, usb?
