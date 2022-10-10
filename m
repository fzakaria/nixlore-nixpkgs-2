From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: Add debug option
Date: Mon, 10 Oct 2022 18:50:28 +0000
Message-ID: <194036.rc991562972@nixpkgs.nixlore.dev>
In-Reply-To: <194036.rc985206257@nixpkgs.nixlore.dev>
References: <194036@nixpkgs.nixlore.dev> <194036.rc985206257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194036#discussion_r991562972
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -58,6 +61,11 @@ in
>  
>      systemd.packages = [ pkgs.polkit.out ];
>  
> +    systemd.services.polkit.serviceConfig.ExecStart = [
> +      ""
> +      "${pkgs.polkit.out}/lib/polkit-1/polkitd ${optionalString (!cfg.debug) "--no-debug"}"
> +    ];

I'm confused by the current PR code. Isn't the flag inverted?
