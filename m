From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Mon, 25 Jul 2022 14:16:08 +0000
Message-ID: <182206.rc928937551@nixpkgs.nixlore.dev>
In-Reply-To: <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev> <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#discussion_r928937551
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vrising-server.nix b/nixos/modules/services/games/vrising-server.nix
> @@ -0,0 +1,174 @@
> [...]
> +      # ExecPreStart. Wine sometimes fails with dll import errors, removing
> +      # .wine resolves this, same issue as reported in the first comment of this
> +      # PR https://github.com/NixOS/nixpkgs/pull/157921
> +      script = ''
> +        rm -rf .wine
> +        mkdir -p $saveDir/Settings
> +        ${pkgs.jq}/bin/jq -n --arg pw "$(< $CREDENTIALS_DIRECTORY/password )" \
> +          '$ENV.hostSettings | fromjson | .Password = $pw' > $saveDir/Settings/ServerHostSettings.json

that'll leak the password in the command line of the jq call. better use `--slurpfile`, eg (untested!)
```suggestion
        ${pkgs.jq}/bin/jq -n --slurpfile pw <(jq -R . < "$CREDENTIALS_DIRECTORY/password") \
          '.Password = $pw[0]' < ${hostSettings} > $saveDir/Settings/ServerHostSettings.json
```
