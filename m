From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Thu, 06 Jul 2023 11:48:23 +0000
Message-ID: <241528.rc1254324710@nixpkgs.nixlore.dev>
In-Reply-To: <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1254324710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,112 @@
> [...]
> +        direnv hook fish | source;
> +      '';
> +    };
> +    nix.settings = lib.mkIf cfg.persistDerivations {
> +      keep-outputs = true;
> +      keep-derivations = true;
> +    };
> +    environment = {

```suggestion
    programs = {
      zsh.interactiveShellInit = ''
        eval "$(direnv hook zsh)"
      '';
      bash.interactiveShellInit = ''
        eval "$(direnv hook bash)"
      '';
      fish.interactiveShellInit = ''
        direnv hook fish | source;
      '';
    };

    nix.settings = lib.mkIf cfg.persistDerivations {
      keep-outputs = true;
      keep-derivations = true;
    };

    environment = {
```
having some new lines improves readability a lot
