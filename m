From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Tue, 07 Mar 2023 19:48:55 +0000
Message-ID: <180469.rc1128480139@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1128466547@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1128466547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1128480139
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    $out/bin/authelia --version | grep "v${version}"
> +    $out/bin/authelia build-info | grep 'v${version}\|nixpkgs'
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru = {
> +    # if overriding replace the postFetch to put your web UI config in internal/server/public_html

Yeah, I moved it after migrating to a source build of the frontend. Will fix
