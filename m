From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tts: init
Date: Sun, 29 Jan 2023 12:47:31 +0000
Message-ID: <213232.rc1089950746@nixpkgs.nixlore.dev>
In-Reply-To: <213232.rc1089915217@nixpkgs.nixlore.dev>
References: <213232@nixpkgs.nixlore.dev> <213232.rc1089915217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213232#discussion_r1089950746
X-GitHub-Login: mweinelt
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

Updated `DeviceAllow` per https://docs.nvidia.com/dgx/pdf/dgx-os-5-user-guide.pdf.
