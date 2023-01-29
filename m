From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tts: init
Date: Sun, 29 Jan 2023 09:40:18 +0000
Message-ID: <213232.rc1089915217@nixpkgs.nixlore.dev>
In-Reply-To: <213232.patch.198713cf8229@nixpkgs.nixlore.dev>
References: <213232@nixpkgs.nixlore.dev> <213232.patch.198713cf8229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213232#discussion_r1089915217
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/tts.nix b/nixos/modules/services/audio/tts.nix
> @@ -0,0 +1,139 @@
> [...]
> +        wantedBy = [
> +          "multi-user.target"
> +        ];
> +        path = with pkgs; [
> +          espeak-ng
> +        ];
> +        environment.HOME = "/var/lib/tts";
> +        serviceConfig = {

I think for cuda support you might also need to support device pahts similar to what you have to support when using docker:

```
 $ sudo docker run -ti --device /dev/nvidia0:/dev/nvidia0 --device /dev/nvidiactl:/dev/nvidiactl --device /dev/nvidia-uvm:/dev/nvidia-uvm tleyden5iwx/ubuntu-cuda /bin/bash
```
