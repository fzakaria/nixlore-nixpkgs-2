From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.dendrite: change ExecStartPre to a list
Date: Thu, 06 Oct 2022 07:32:07 +0000
Message-ID: <178447.rc988649836@nixpkgs.nixlore.dev>
In-Reply-To: <178447.patch.7cee18eef353@nixpkgs.nixlore.dev>
References: <178447@nixpkgs.nixlore.dev> <178447.patch.7cee18eef353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178447#discussion_r988649836
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/dendrite.nix b/nixos/modules/services/matrix/dendrite.nix
> @@ -271,11 +276,6 @@ in
>          LimitNOFILE = 65535;
>          EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
>          LoadCredential = cfg.loadCredential;
> -        ExecStartPre = ''
> -          ${pkgs.envsubst}/bin/envsubst \
> -            -i ${configurationYaml} \
> -            -o /run/dendrite/dendrite.yaml
> -        '';

If you make this a list instead of a string, than its possible to expand the list by defining your own lists in your own config:

```
ExecStartPre = [''
  ${pkgs.envsubst}/bin/envsubst \
    -i ${configurationYaml} \
    -o /run/dendrite/dendrite.yaml
''];
```

I would prefer this approach because it saves one additional nix build (with expensive sandbox setup) and it makes the unit file more readable by not having additional scripts to look at.
