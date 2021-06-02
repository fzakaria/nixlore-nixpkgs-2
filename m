From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Wed, 02 Jun 2021 11:01:56 +0000
Message-ID: <106465.rc643851271@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r643851271
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/globalprotect-vpn.nix b/nixos/modules/services/networking/globalprotect-vpn.nix
> @@ -0,0 +1,43 @@
> [...]
> +      description = "GlobalProtect openconnect DBus service";
> +      serviceConfig = {
> +        Environment="\"LANG=en_US.utf8\"";
> +        Type="dbus";
> +        BusName="com.yuezk.qt.GPService";
> +        ExecStart=execStart;
> +      };
> +      wantedBy = [ "multi-user.target" ];

```suggestion
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];
```
