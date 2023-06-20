From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Tue, 20 Jun 2023 12:08:52 +0000
Message-ID: <237824.rc1235171299@nixpkgs.nixlore.dev>
In-Reply-To: <237824.patch.a9508880249b@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.patch.a9508880249b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1235171299
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole-client.nix b/nixos/modules/services/web-apps/guacamole-client.nix
> @@ -0,0 +1,60 @@
> [...]
> +in
> +{
> +  options = {
> +    services.guacamole-client = {
> +      enable = lib.mkEnableOption (lib.mdDoc "Apache Guacamole Client (Tomcat)");
> +      package = lib.mkPackageOptionMD pkgs "guacamole-client" { };
> +
> +      guacamoleProperties = lib.mkOption {

the usual name for this option would be `settings` per RFC42. at least `guacamole` is redundant here
