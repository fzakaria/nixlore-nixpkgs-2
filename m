From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Mon, 09 Nov 2020 16:27:06 +0000
Message-ID: <103138.rc519943281@nixpkgs.nixlore.dev>
In-Reply-To: <103138.rc519452112@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.rc519452112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r519943281
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
> @@ -0,0 +1,135 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    users = {
> +      users."${cfg.user}" = {
> +        description = "Pleroma user";
> +        home = "/var/lib/pleroma";

The way I handle those things:

```
fileSystems."/var/lib/service" = {
   fsType = "none";
   options = "bind";
   device = "/somewhere/where/my/data/is/stored";
};
```

While I hate it not being configurable it also ensures that there is a defined set of directories that are being mutated by a daemon (and I do not have to guess or read more docs). If I do not care about the data I do not mount a proper volume there but if I do I usually store it elsewhere.
