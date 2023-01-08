From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: init at 7.0.2
Date: Sun, 08 Jan 2023 17:04:33 +0000
Message-ID: <207770.rc1064174174@nixpkgs.nixlore.dev>
In-Reply-To: <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
References: <207770@nixpkgs.nixlore.dev> <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207770#discussion_r1064174174
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +    # create wrapper to set SHIP_HOME env var
> +    makeWrapper $out/share/soh.elf $out/bin/soh \
> +      --chdir $out/share \
> +      --argv0 soh
> +
> +    # Workaround because makeWrapper uses single quotes instead of double when using `--set`
> +    # Needed because $HOME needs to be replaced with users home on runtime.
> +    sed -i '1 a export SHIP_HOME="$HOME/.local/share/ShipOfHarkinian"' $out/bin/soh

Cleaner approach to the wrapper, in combination with the suggestion above. 
```suggestion
    cp soh.elf $out/bin/soh
    
    # Without SHIP_HOME set soh attempts to write to the nix store. This is an ad-hoc version of makeWrapper's --set-default flag, 
    # required because that does not allow for variable expansion at runtime.
    wrapProgram $out/bin/soh --run 'export SHIP_HOME="''${SHIP_HOME:-"$HOME/.local/share/ShipOfHarkinian"}"'
```
