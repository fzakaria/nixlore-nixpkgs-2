From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Mon, 11 Oct 2021 16:42:11 +0000
Message-ID: <139948.rc726331844@nixpkgs.nixlore.dev>
In-Reply-To: <139948.rc718772102@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.rc718772102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r726331844
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
> @@ -0,0 +1,334 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      path = [ pkgs.chromedriver pkgs.chromium pkgs.ffmpeg-full ];
> +
> +      script = (concatStrings (mapAttrsToList
> +        (name: env: ''
> +          export ${toVarName "${name}_control"}=$(cat ${env.control.login.passwordFile})

I also tested this by adding spaces to the existing passwords at `/var/lib/jitsi-meet/jibri-recorder-secret` and `/var/lib/jitsi-meet/jibri-auth-secret` and then restarting the services for `jibri` and `jitsi-meet-init-secrets`. This did not overwrite the existing password files, and I'm pretty sure it has initiated use of the new passwords with spaces without causing any problems.
