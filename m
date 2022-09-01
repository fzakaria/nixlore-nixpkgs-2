From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh-go: add module
Date: Thu, 01 Sep 2022 18:02:18 +0000
Message-ID: <187026.rc960959670@nixpkgs.nixlore.dev>
In-Reply-To: <187026.rc960379887@nixpkgs.nixlore.dev>
References: <187026@nixpkgs.nixlore.dev> <187026.rc960379887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187026#discussion_r960959670
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/endlessh-go.nix b/nixos/modules/services/security/endlessh-go.nix
> @@ -0,0 +1,136 @@
> [...]
> +{
> +  options.services.endlessh-go = {
> +    enable = mkEnableOption "endlessh-go service";
> +
> +    listenAddress = mkOption {
> +      type = types.str;
> +      default = "0.0.0.0";
> +      example = "[::]";

It works, but the TCP version binding is managed by the `-conn_type` which can be either `tcp`, `tcp4` or `tcp6`. I was assuming that `tcp` should bind to both versions but it only builds to tcp4 (I guess this is an upstream bug). In short, if you want to bind to `[::]` you need to also pass `-conn_type=tcp6`.

Since this service is a honeypot, and since we can't allow multiple binds, I think the sensible approach would be to bind to ipv4 by default assuming that tcp4 will get more traffic.
