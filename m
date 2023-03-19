From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Sun, 19 Mar 2023 14:19:38 +0000
Message-ID: <180469.rc1141374096@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.274100c1ef61@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.274100c1ef61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1141374096
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/authelia.nix b/nixos/tests/authelia.nix
> @@ -0,0 +1,172 @@
> +# Test Traefik as a reverse proxy of a local web service
> +# and a Docker container.
> +import ./make-test-python.nix ({ pkgs, ... }: {
> +  name = "authelia";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ jk ];
> +  };

```suggestion
import ./make-test-python.nix ({ lib, pkgs, ... }: {
  name = "authelia";
  meta.maintainers = with lib.maintainers; [ jk ];
};
```
