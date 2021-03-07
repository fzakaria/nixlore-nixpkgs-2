From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 07 Mar 2021 02:38:25 +0000
Message-ID: <114449.rc588961671@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r588961671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/glow-lang.nix b/pkgs/development/compilers/gerbil/glow-lang.nix
> @@ -0,0 +1,44 @@
> [...]
> +    GLOW_SOURCE="\''${GLOW_SOURCE:-$out/share/glow}"
> +    GERBIL_PATH="\$HOME/.cache/glow/gerbil"
> +    export GERBIL_PATH GERBIL_LOADPATH GLOW_SOURCE ORIG_GERBIL_PATH ORIG_GERBIL_LOADPATH ORIG_GERBIL_HOME
> +    exec ${gerbil}/bin/gxi $out/gerbil/lib/mukn/glow/main.ss "\$@"
> +    END
> +    chmod a+x $out/bin/glow
> +    '';
> +  meta = {

```suggestion
  '';

  meta = with lib; {
```
