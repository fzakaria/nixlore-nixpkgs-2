From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmpk: 0.5.1 -> 0.7.2
Date: Wed, 11 Nov 2020 11:15:37 +0000
Message-ID: <102521.rc521286876@nixpkgs.nixlore.dev>
In-Reply-To: <102521.patch.fd9f28c396f4@nixpkgs.nixlore.dev>
References: <102521@nixpkgs.nixlore.dev> <102521.patch.fd9f28c396f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102521#discussion_r521286876
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24106,7 +24106,7 @@ in
>      onlyLibVLC = true;
>    };
>  
> -  vmpk = callPackage ../applications/audio/vmpk { };
> +  vmpk = qt5.callPackage ../applications/audio/vmpk { inherit (libsForQt5) drumstick; };

Please use libsForQt5.callPackage to provide drumstick (`vmpk = libsForQt5.callPackage ../applications/audio/vmpk { };`).
