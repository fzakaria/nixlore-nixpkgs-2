From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfsd: run rpc-statd as a normal user
Date: Sun, 06 Sep 2020 13:55:55 +0000
Message-ID: <96844.rc484073303@nixpkgs.nixlore.dev>
In-Reply-To: <96844.patch.d6264419f5c2@nixpkgs.nixlore.dev>
References: <96844@nixpkgs.nixlore.dev> <96844.patch.d6264419f5c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96844#discussion_r484073303
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/nfsd.nix b/nixos/modules/services/network-filesystems/nfsd.nix
> @@ -140,36 +142,37 @@ in
> [...]
> +      '';
> +    };
>  
> +    # rpc-statd will drop privileges by changing user from root to the owner of
> +    # /var/lib/nfs
> +    systemd.tmpfiles.rules = [
> +      "d /var/lib/nfs          0700 ${rpcUser} ${rpcUser} - -"
> +      "d /var/lib/nfs/recovery 0755 root root             - -"

Does this throw a silent runtime error with `systemd-tmpfiles` stating unsafe transition? I'm thinking it will... :thinking:
