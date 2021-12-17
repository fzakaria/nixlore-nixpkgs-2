From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nncp: 7.7.0 -> 8.0.2, add NixOS module
Date: Fri, 17 Dec 2021 14:52:44 +0000
Message-ID: <146011.rc771454136@nixpkgs.nixlore.dev>
In-Reply-To: <146011.rc759237174@nixpkgs.nixlore.dev>
References: <146011@nixpkgs.nixlore.dev> <146011.rc759237174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146011#discussion_r771454136
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nncp.nix b/nixos/modules/services/networking/nncp.nix
> @@ -0,0 +1,151 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf (programCfg.enable or daemonCfg.enable) {
> +
> +    programs.nncp.settings = {
> +      spool = mkDefault "/var/spool/nncp";
> +      log = mkDefault "/var/spool/nncp/log";

This is a traditional [spool directory](https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch05s14.html) and I would not move it. It would contradict the spirit of NNCP as a UUCP replacement as well as the documentation.
