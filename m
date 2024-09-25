From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kresd: add RFC 42 style .settings [experimental]
Date: Wed, 25 Sep 2024 14:58:20 +0000
Message-ID: <154610.rc1775406571@nixpkgs.nixlore.dev>
In-Reply-To: <154610.patch.ae9524ebec59@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev> <154610.patch.ae9524ebec59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610#discussion_r1775406571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
> @@ -137,6 +188,18 @@ in {
> [...]
> -    systemd.services."kresd@".stopIfChanged = false;
> +    systemd.services.knot-resolver.stopIfChanged = false;
> +
> +
> +    # TODO: also install shell completions, maybe man pages, etc.
> +    environment.systemPackages = [
> +      (pkgs.runCommandLocal "knot-resolver-cmds"
> +        { buildInputs = [ pkgs.makeWrapper ]; }

```suggestion
        { nativeBuildInputs = [ pkgs.makeWrapper ]; }
```
