From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 13:24:37 +0000
Message-ID: <95854.rc479769643@nixpkgs.nixlore.dev>
In-Reply-To: <95854.patch.f4e79cbde01d@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.patch.f4e79cbde01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r479769643
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,193 @@
> [...]
> +    settings = mkOption {
> +      description = ''Configuration for the appservice, see <link xlink:href="https://github.com/matrix-org/matrix-appservice-irc/blob/${pkgs.matrix-appservice-irc.version}/config.sample.yaml"/> for supported values'';
> +      default = {};
> +      type = submodule {
> +        freeformType = unspecified;
> +
> +        options = {
> +          homeserver = mkOption {

This restricts the possible options that are usable below homeserver.

https://github.com/matrix-org/matrix-appservice-irc/blob/develop/config.schema.yml#L33-L50

```
error: The option `services.matrix-appservice-irc.settings.homeserver.enablePresence' defined in `/etc/nixos/config/matrix/appservice-irc.nix' does not exist.
```
