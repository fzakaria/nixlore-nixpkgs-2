From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 17 Jun 2022 02:31:49 +0000
Message-ID: <175919.rc899712141@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc895173935@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc895173935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r899712141
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,185 @@
> [...]
> +      export $(cat ${environmentFile} | xargs);
> +      ${pkg}/bin/healthchecks-manage "$@"
> +    EOF
> +  '');
> +in
> +{
> +  options.services.healthchecks = {
> +    enable = mkEnableOption "healthchecks";

LGTM :+1:
