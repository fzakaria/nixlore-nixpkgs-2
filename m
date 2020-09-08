From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/picom: add experimentalBackends option
Date: Tue, 08 Sep 2020 12:01:26 +0000
Message-ID: <97390.rc484861906@nixpkgs.nixlore.dev>
In-Reply-To: <97390.patch.b6139e58e3ae@nixpkgs.nixlore.dev>
References: <97390@nixpkgs.nixlore.dev> <97390.patch.b6139e58e3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97390#discussion_r484861906
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -302,7 +310,8 @@ in {
>        };
>  
>        serviceConfig = {
> -        ExecStart = "${pkgs.picom}/bin/picom --config ${configFile}";
> +        ExecStart = "${pkgs.picom}/bin/picom --config ${configFile}"
> +          + (if cfg.experimentalBackends then " --experimental-backends" else "");

```suggestion
          + (optionalString cfg.experimentalBackends " --experimental-backends");
```
