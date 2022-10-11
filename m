From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/aliases: make mpv-with-scripts migration easier to understand
Date: Tue, 11 Oct 2022 18:24:54 +0000
Message-ID: <193042.rc992652865@nixpkgs.nixlore.dev>
In-Reply-To: <193042.patch.d19c0a65e46a@nixpkgs.nixlore.dev>
References: <193042@nixpkgs.nixlore.dev> <193042.patch.d19c0a65e46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193042#discussion_r992652865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -745,7 +745,7 @@ mapAliases ({
>    mesa_drivers = throw "'mesa_drivers' has been renamed to/replaced by 'mesa.drivers'"; # Converted to throw 2022-09-24
>    mesa_noglu = throw "'mesa_noglu' has been renamed to/replaced by 'mesa'"; # Converted to throw 2022-02-22
>  
> -  mpv-with-scripts = throw "'mpv-with-scripts' has been renamed to/replaced by 'self.wrapMpv'"; # Converted to throw 2022-09-24
> +  mpv-with-scripts = throw "'mpv-with-scripts' has been renamed to/replaced by 'mpv' or with '(mpv.override {scripts = [mpvScripts.plugin-name];})' if you need plugins."; # Converted to throw 2022-09-24

```suggestion
  mpv-with-scripts = throw "'mpv-with-scripts' has been renamed to/replaced by 'mpv' or with 'mpv.override { scripts = [ mpvScripts.plugin-name ]; }' if you where using plugins."; # Converted to throw 2022-09-24
```
