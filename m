From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Sat, 09 Oct 2021 02:22:15 +0000
Message-ID: <139948.rc725417239@nixpkgs.nixlore.dev>
In-Reply-To: <139948.rc718772102@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.rc718772102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r725417239
X-GitHub-Login: tomberek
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

Yes, that should be space-safe. (did a quick test with bash, but please let me know if i'm mistaken)
