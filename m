From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/arion: init
Date: Fri, 29 Oct 2021 16:15:31 +0000
Message-ID: <143451.rc739373031@nixpkgs.nixlore.dev>
In-Reply-To: <143451.patch.c0deeb0592e3@nixpkgs.nixlore.dev>
References: <143451@nixpkgs.nixlore.dev> <143451.patch.c0deeb0592e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143451#discussion_r739373031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/arion.nix b/nixos/modules/virtualisation/arion.nix
> @@ -0,0 +1,105 @@
> [...]
> +      {
> +        systemd = mkMerge (map (p: p._systemd) (attrValues cfg.projects));
> +      }
> +      (mkIf (cfg.backend == "podman-socket") {
> +        virtualisation.docker.enable = false;
> +        virtualisation.podman.enable = true;
> +        virtualisation.podman.dockerSocket.enable = true;
> +        virtualisation.podman.defaultNetwork.dnsname.enable = true;

```suggestion
        virtualisation.podman = {
          enable = true;
          dockerSocket.enable = true;
          defaultNetwork.dnsname.enable = true;
        };
```
I am a big fan of that syntax because it has way less repetition.
