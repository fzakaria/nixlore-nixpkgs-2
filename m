From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Mon, 13 Mar 2023 22:08:31 +0000
Message-ID: <221075.rc1134665455@nixpkgs.nixlore.dev>
In-Reply-To: <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev> <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#discussion_r1134665455
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.greetd.enable = true;
> +
> +    environment.etc = {
> +      "greetd/regreet.toml".source = settingsType.generate "regreet.toml" cfg.settings;
> +      "greetd/regreet.css".source = pkgs.writeText "regreet.css" cfg.extraCss;

Does `pkgs.writeText` allow for a `lib.types.path` to be passed as a second parameter? I was expecting to see this line changed to
```nix
{
  "greetd/regreet.css" =
    if lib.isPath cfg.extraCss
    then {source = cfg.extraCss;}
    else {text = cfg.extraCss;};
}
```
