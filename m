From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Thu, 14 Jul 2022 17:54:16 +0000
Message-ID: <181145.rc921428732@nixpkgs.nixlore.dev>
In-Reply-To: <181145.rc921148144@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev> <181145.rc921148144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#discussion_r921428732
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/realmd/default.nix b/pkgs/os-specific/linux/realmd/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +               next;
> +            }
> +            if ($1 ~ "winbindd") {
> +               print $1, "=", "${samba}/sbin/winbindd";
> +               next;
> +            }
> +            # if ($1 ~ "adcli") {
> +            #    print $1, "=", "$adcli}/sbin/adcli";

I removed the { from ${adcli} because adcli isnt merged yet, so it will try to access a variable that doesnt exist
