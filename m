From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox-syncserver: init
Date: Thu, 11 Aug 2022 20:23:03 +0000
Message-ID: <176835.rc943909720@nixpkgs.nixlore.dev>
In-Reply-To: <176835.rc943895138@nixpkgs.nixlore.dev>
References: <176835@nixpkgs.nixlore.dev> <176835.rc943895138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176835#discussion_r943909720
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -0,0 +1,339 @@
> [...]
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        ProtectClock = true;
> +        ProtectKernelLogs = true;
> +        ProtectControlGroups = true;
> +        ProtectKernelModules = true;
> +        SystemCallArchitectures = "native";
> +        MemoryDenyWriteExecute = false; # needed by python cffi

python-cffi requires W+X
