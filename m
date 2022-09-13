From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Tue, 13 Sep 2022 14:37:54 +0000
Message-ID: <188949.rc969715799@nixpkgs.nixlore.dev>
In-Reply-To: <188949.rc969714458@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.rc969714458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r969715799
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -0,0 +1,222 @@
> [...]
> +      serviceConfig = {
> +        Type = "exec";
> +        EnvironmentFile = mkIf (cfg.secretFile != null) [ cfg.secretFile ];
> +        ExecStartPre = [
> +          # StateDirectory cannot be used when DynamicUser = true is set this way.
> +          # Indeed, it will try to create all the folders and realize one of them already exist.
> +          # Therefore, we have to create it ourselves.
> +          "${pkgs.coreutils}/bin/mkdir -p $STATE_DIRECTORY/listmonk/uploads"

I am pretty convinced that I ran the test myself, but hm, let me check
