From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Thu, 07 Dec 2023 06:02:27 +0000
Message-ID: <243050.rc1418426151@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1261060450@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1261060450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1418426151
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,203 @@
> [...]
> +        ExecStart = ''
> +          ${cfg.package}/bin/libretranslate \
> +            --host ${cfg.host} \
> +            --port ${toString cfg.port} \
> +            ${lib.optionalString cfg.enableApiKeys "--api-keys"} \
> +            ${lib.optionalString cfg.disableWebUI "--disable-web-ui"} \
> +            ${lib.optionalString cfg.updateModels "--update-models"} \
> +            ${lib.optionalString (cfg.threads != null) "--threads ${toString cfg.threads}"} \

I still think both of these solutions are viable, but the types in the examples you're providing are a bit faulty

In the first instance, you're calling `lib.concatStringsSep` which expects a list of strings, on `cfg.extraArgs` which is an attrset. I can't find the original example of how it was reduced down to a string, but I suspect the original type was a list of strings concatenated with spaces?

In the second, instance, it looks like you're trying to set `extraArgs` to something in-between of an attrset and a list. How about setting it like this?

```nix
    extraArgs = {
      debug = true;
      url-prefix = "translate";
    };
```
