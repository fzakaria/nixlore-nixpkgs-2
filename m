From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 11 Feb 2021 08:15:04 +0000
Message-ID: <109561.rc574311316@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc574286868@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc574286868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r574311316
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,208 @@
> [...]
> +        StateDirectory = "matrix-dendrite";
> +        WorkingDirectory = workingDir;
> +        ExecReload = "kill -HUP $MAINPID";
> +        Restart = "on-failure";
> +      };
> +      script = lib.concatStringsSep "\n" (
> +        lib.optionals (cfg.registrationSecretFile != null) [
> +          "eval export $(cat ${cfg.registrationSecretFile} | ${pkgs.jq}/bin/jq -aR . )"

One more thing. If you're gonna use a generic env file approach, you could just use  `serviceConfig.EnvironmentFile` so you don't have to eval/export or any scripts at all. You could simply do something like:

```nix
{
  preStart    = ''
    ${pkgs.envsubst}/bin/envsubst \
    -o /var/run/matrix-dendrite/config.yaml \
    -i ${configurationYaml}
  '';

  serviceConfig = {
    # ...
    RuntimeDirectory = "matrix-dendrite";
    RuntimeDirectoryMode = "700";
    EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
    ExecStart = [ dendriteServerCmd ];
  };
}
```
