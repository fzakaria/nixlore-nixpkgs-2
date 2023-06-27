From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 27 Jun 2023 13:07:35 +0000
Message-ID: <238777.rc1243705913@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237006860@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237006860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1243705913
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,137 @@
> [...]
> +      })
> +
> +      #need the following lines for NixOS to recongnize, that it indeed should start these services
> +      (lib.mkIf cfg.serverEnable {
> +        systemd.services."esdm-server".wantedBy = [ "basic.target" ];
> +        systemd.services."esdm-server".serviceConfig = lib.mkIf cfg.verbose {
> +          ExecStart = [
> +            " " # unset previous value defined in 'esdm-server.service.in'

It is now changed to 'esdm-server.service' and so are the other 3 lines.
