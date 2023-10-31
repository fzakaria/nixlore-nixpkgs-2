From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Tue, 31 Oct 2023 22:18:42 +0000
Message-ID: <230380.rc1378215459@nixpkgs.nixlore.dev>
In-Reply-To: <230380.patch.b2fccae80913@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.patch.b2fccae80913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1378215459
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js.nix b/nixos/modules/services/home-automation/zwave-js.nix
> @@ -0,0 +1,150 @@
> [...]
> +  defaultConfig = {
> +  };
> +  mergedConfigFile = "/run/zwave-js/config.json";
> +  settingsFormat = pkgs.formats.json {};
> +in {
> +
> +  options.services.zwave-js = {
> +    enable = mkEnableOption (mdDoc "Start the zwave-js server on boot");

This setting is gonna end up weird in the manual. While it's not really obvious, `mkEnableOption` automatically prepends "Whether to enable" before the sentence, effectively making this "Whether to enable Start the zwave-js server on boot". Let's change it up a bit.

```suggestion
    enable = mkEnableOption (mdDoc "the zwave-js server on boot");
```
