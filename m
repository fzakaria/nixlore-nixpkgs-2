From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Mon, 19 Sep 2022 13:52:10 +0000
Message-ID: <180469.rc974273837@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r974273837
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    $out/bin/authelia --version | grep "v${version}"
> +    $out/bin/authelia build-info | grep 'v${version}\|nixpkgs'
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru = {
> +    # if overriding replace the postFetch to put your UI config in internal/server/public_html

the `postPatch` you meant?
