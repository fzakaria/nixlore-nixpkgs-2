From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: allow quoted values in /etc/os-release
Date: Tue, 08 Mar 2022 13:54:21 +0000
Message-ID: <163320.rc821684161@nixpkgs.nixlore.dev>
In-Reply-To: <163320.patch.3b552d44a1c4@nixpkgs.nixlore.dev>
References: <163320@nixpkgs.nixlore.dev> <163320.patch.3b552d44a1c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163320#discussion_r821684161
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -59,7 +59,7 @@
>  # This is a NixOS installation if it has /etc/NIXOS or a proper
>  # /etc/os-release.
>  die "This is not a NixOS installation!\n" unless
> -    -f "/etc/NIXOS" || (read_file("/etc/os-release", err_mode => 'quiet') // "") =~ /ID=nixos/s;
> +    -f "/etc/NIXOS" || (read_file("/etc/os-release", err_mode => 'quiet') // "") =~ /ID="?nixos"?/s;

Maybe we could broaden the `NIXOS` check?
```suggestion
    -e "/etc/NIXOS" || (read_file("/etc/os-release", err_mode => 'quiet') // "") =~ /ID="?nixos"?/s;
```
