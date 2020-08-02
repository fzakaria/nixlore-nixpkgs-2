From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapserver: update module to work with snapcast 0.20
Date: Sun, 02 Aug 2020 14:58:26 +0000
Message-ID: <94071.rc464087691@nixpkgs.nixlore.dev>
In-Reply-To: <94071.rc464083275@nixpkgs.nixlore.dev>
References: <94071@nixpkgs.nixlore.dev> <94071.rc464083275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94071#discussion_r464087691
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -31,27 +31,42 @@ let
> [...]
> +    ++ optionals cfg.http.enable [
> +      "--http.address ${cfg.http.listenAddress}"
> +      "--http.port ${toString cfg.http.port}"
> +    ] ++ optional (cfg.http.docRoot != null) "--http.doc_root \"${toString cfg.http.docRoot}\"");
>  
>  in {
> +  imports = [
> +    (mkRenamedOptionModule [ "services" "snapserver" "controlPort"] [ "services" "snapserver" "tcp" "port" ])

Fixed. Good catch.
