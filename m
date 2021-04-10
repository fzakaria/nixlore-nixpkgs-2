From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Sat, 10 Apr 2021 14:17:38 +0000
Message-ID: <119039.rc611050344@nixpkgs.nixlore.dev>
In-Reply-To: <119039.rc611049353@nixpkgs.nixlore.dev>
References: <119039@nixpkgs.nixlore.dev> <119039.rc611049353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119039#discussion_r611050344
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -119,13 +119,15 @@ with lib;
>      };
>  
>      sslCertificate = mkOption {
> -      type = types.path;
> +      type = types.nullOr types.path;
> +      default = null;
>        example = "/var/host.cert";
>        description = "Path to server SSL certificate.";

I think the point here was that your configuration isn't the norm and could be a cause of confusion. Added documentation would clarify.

And speaking of clarification, I should clarify my prior comment: I was making a bit of a joke that existing nixos code isn't always the best so that shouldn't be your only justification. Maybe that nixos code was written long ago and could be improved. I didn't even look at the option to validate if my comment was valid or not, it was just to demonstrate a point.
