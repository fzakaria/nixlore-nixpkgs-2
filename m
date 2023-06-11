From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: support nginx
Date: Sun, 11 Jun 2023 04:04:24 +0000
Message-ID: <232536.rc1225698156@nixpkgs.nixlore.dev>
In-Reply-To: <232536.rc1224249566@nixpkgs.nixlore.dev>
References: <232536@nixpkgs.nixlore.dev> <232536.rc1224249566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232536#discussion_r1225698156
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -140,6 +141,50 @@ in
>          };
>        };
>  
> +      services.nginx = mkIf cfg.nginx.enable {
> +        enable = mkDefault true;
> +        virtualHosts."${cfg.settings.hostname}" = {

yes, most services in nixpkgs leave ACME/SSL up to the user. a config with those enabled would look like this:

```nix
services.lemmy = {
  enable = true;
  settings.hostname = "lemmy.example.com";
  nginx.enable = true;
};

# `nginx.enable` above creates a "lemmy.example.com" virtualhost, and you can add to it like so:
services.nginx.virtualHosts."lemmy.example.com" = {
  forceSSL = true;
  enableACME = true;
};
```

"option definition merging" and "nixos module system" would be the topics to study if you're curious how the above works under the hood (i don't have specific resources for that handy, but [here's](https://nixos.wiki/wiki/Support) usually where i start).
