From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acme-dns: init at 1.0; nixos/acme-dns: init; nixos/acme-dns: init
Date: Tue, 30 May 2023 00:48:55 +0000
Message-ID: <234207.rc1209610654@nixpkgs.nixlore.dev>
In-Reply-To: <234207.patch.d0af39521bf9@nixpkgs.nixlore.dev>
References: <234207@nixpkgs.nixlore.dev> <234207.patch.d0af39521bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234207#discussion_r1209610654
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/acme-dns.nix b/nixos/modules/services/networking/acme-dns.nix
> @@ -0,0 +1,153 @@
> [...]
> +        StateDirectory = "acme-dns";
> +        User = "acme-dns";
> +        Group = "acme-dns";
> +        DynamicUser = true;
> +        Restart = "on-failure";
> +      };
> +    };
> +  };

It might make maintenance easier to install https://github.com/joohoi/acme-dns/blob/master/acme-dns.service to `$out/lib/systemd/system/acme-dns.service`, and override the differences here (like `ExecStart`)
