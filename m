From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Wed, 02 Jun 2021 11:01:39 +0000
Message-ID: <106465.rc643851076@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r643851076
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/globalprotect-vpn.nix b/nixos/modules/services/networking/globalprotect-vpn.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  config = {
> +    services.dbus.packages = [ pkgs.globalprotect-openconnect ];
> +
> +    systemd.services.gpservice = {
> +      description = "GlobalProtect openconnect DBus service";
> +      serviceConfig = {
> +        Environment="\"LANG=en_US.utf8\"";

Also is this really necessary? `LANG` is already added to the environment of systemd services by default as far as I can see (`systemctl show-environment`). If necessary it probably should use `config.i18n.defaultLocale`.

```suggestion
      description = "GlobalProtect openconnect DBus service";
      environment = {
        LANG = "en_US.utf8";
      };
      serviceConfig = {
```
