From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Tue, 13 Jun 2023 18:51:44 +0000
Message-ID: <215316.rc1228568537@nixpkgs.nixlore.dev>
In-Reply-To: <215316.patch.f17386111e6b@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev> <215316.patch.f17386111e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#discussion_r1228568537
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34884,15 +34884,16 @@ with pkgs;
> [...]
> +  libtransmission_4 = transmission.override {
>      installLib = true;
>      enableDaemon = false;
>      enableCli = false;
>    };
>    transmission-gtk = transmission.override { enableGTK3 = true; };
>    transmission-qt = transmission.override { enableQt = true; };
> +  libtransmission = transmission_3;

This should probably go to `aliases.nix`. The only consumer, torrential already uses `transmission_3` directly.
