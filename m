From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dbus: re-add a dummy socketActivated option
Date: Sat, 24 Oct 2020 17:45:30 +0000
Message-ID: <101409.rc511496518@nixpkgs.nixlore.dev>
In-Reply-To: <101409.patch.94819fdb5f0b@nixpkgs.nixlore.dev>
References: <101409@nixpkgs.nixlore.dev> <101409.patch.94819fdb5f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101409#discussion_r511496518
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -57,12 +50,29 @@ in
> [...]
>    config = mkIf cfg.enable {
> +    warnings = optional (cfg.socketActivated != null) (
> +      let
> +        files = showFiles options.services.dbus.socketActivated.files;
> +      in
> +        "The option 'services.dbus.socketActivated' in ${files} no longer has"
> +        + " any effect. The user D-Bus session is now always socket activated"
> +        + " and can safely be removed."

Nit:

```suggestion
        + " any effect and can be safely removed: the user D-Bus session is"
        + " now always socket activated."
```

"is now always socket activated and can safely be removed" feels non-sequitur (the "safely be removed" does not apply to the "user D-Bus session", but instead to the option `services.dbus.socketActivated`).
