From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: init module
Date: Sat, 08 Oct 2022 19:10:39 +0000
Message-ID: <189269.rc990677849@nixpkgs.nixlore.dev>
In-Reply-To: <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
References: <189269@nixpkgs.nixlore.dev> <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189269#discussion_r990677849
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -0,0 +1,63 @@
> [...]
> +          ProtectKernelModules = "yes";
> +          ProtectKernelLogs = "yes";
> +          ProtectControlGroups = "yes";
> +          PrivateDevices = "yes";
> +          RestrictSUIDSGID = "yes";
> +          RestrictNamespaces = "yes";
> +          RestrictRealtime = "yes";
> +          MemoryDenyWriteExecute = "yes";

Please replace every instance of `"yes"` with `true` -- our systemd module converts `true` to `"yes"` automatically.
