From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kea: Allow specifying custom config file
Date: Fri, 11 Mar 2022 10:07:46 +0000
Message-ID: <163658.rc824567936@nixpkgs.nixlore.dev>
In-Reply-To: <163658.patch.799bda94db01@nixpkgs.nixlore.dev>
References: <163658@nixpkgs.nixlore.dev> <163658.patch.799bda94db01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163658#discussion_r824567936
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
> @@ -9,20 +9,26 @@ with lib;
> [...]
>  
> +  xor = x: y: (!x && y) || (x && !y);
>    format = pkgs.formats.json {};
>  
> -  ctrlAgentConfig = format.generate "kea-ctrl-agent.conf" {
> +  choose = x: y: if x != null then x else y;
> +
> +  ctrlAgentConfig = choose cfg.ctrl-agent.configFile (format.generate "kea-ctrl-agent.conf" {

```suggestion
  ctrlAgentConfig = cfg.ctrl-agent.configFile or (format.generate "kea-ctrl-agent.conf" {
```

The select operator allows passing a default like that, so we can get rid of `choose`. https://nixos.org/manual/nix/stable/expressions/language-operators.html
