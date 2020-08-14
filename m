From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nar-serve: init at 0.3.0
Date: Fri, 14 Aug 2020 12:20:37 +0000
Message-ID: <95420.rc470590109@nixpkgs.nixlore.dev>
In-Reply-To: <95420.patch.d15ece8a7098@nixpkgs.nixlore.dev>
References: <95420@nixpkgs.nixlore.dev> <95420.patch.d15ece8a7098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95420#discussion_r470590109
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nar-serve.nix b/nixos/modules/services/networking/nar-serve.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +  options = {
> +    services.nar-serve = {
> +      enable = mkEnableOption "serve NAR file content with a webserver";
> +
> +      port = mkOption {
> +        type = types.int;
> +        default = 5000;

let's pick a relatively unique port number to avoid port clashes. `8383` doesn't seem to be allocated in nixpkgs.
