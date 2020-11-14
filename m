From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plik: init at 1.3.1
Date: Sat, 14 Nov 2020 17:10:48 +0000
Message-ID: <103705.rc523441072@nixpkgs.nixlore.dev>
In-Reply-To: <103705.rc523335846@nixpkgs.nixlore.dev>
References: <103705@nixpkgs.nixlore.dev> <103705.rc523335846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103705#discussion_r523441072
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plikd.nix b/nixos/modules/services/misc/plikd.nix
> @@ -0,0 +1,84 @@
> [...]
> +        type = types.str;
> +        default = "plikd";
> +        description = "User account under which Plikd runs.";
> +      };
> +
> +      settings = mkOption {
> +        type = format.type;
> +        default = {

Sure take a look:
```
config = mkIf cfg.enable {
  services.plikd.settings = mapAttrs (name: mkDefault) {
    ListenPort = 8080;
    ListenAddress = "localhost";
    DataBackend = "file";
    ...
  };
}
```

Your values will be default but easily overridden by the sysadmin.
