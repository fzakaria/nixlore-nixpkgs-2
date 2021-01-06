From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appgate-sdp: init at 5.1.2
Date: Wed, 06 Jan 2021 15:11:21 +0000
Message-ID: <108402.rc552699969@nixpkgs.nixlore.dev>
In-Reply-To: <108402.rc551566322@nixpkgs.nixlore.dev>
References: <108402@nixpkgs.nixlore.dev> <108402.rc551566322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108402#discussion_r552699969
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/appgate-sdp.nix b/nixos/modules/programs/appgate-sdp.nix
> @@ -0,0 +1,84 @@
> [...]
> +    systemd.services = {
> +      appgatedriver = {
> +        description = "AppGate driver service";
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {
> +          Restart = "always";
> +          Type = "forking";
> +          ExecStartPre = ''

Indeed it does include unit files, but I'm not sure how to wrap those.
