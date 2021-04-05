From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vouch-proxy: init at 0.23.1
Date: Mon, 05 Apr 2021 18:30:38 +0000
Message-ID: <118615.rc607252068@nixpkgs.nixlore.dev>
In-Reply-To: <118615.patch.6a0969542dbb@nixpkgs.nixlore.dev>
References: <118615@nixpkgs.nixlore.dev> <118615.patch.6a0969542dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118615#discussion_r607252068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vouch-proxy/default.nix b/pkgs/servers/vouch-proxy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postInstall = ''
> +    cp -r static/ templates/ $out
> +    wrapProgram "$out/bin/vouch-proxy" --set VOUCH_ROOT "$out"
> +  '';
> +
> +  meta = with pkgs.lib; {
> +    description = "Vouch-proxy is an SSO and OAuth / OIDC login solution for Nginx using the auth_request module";
> +    license = licenses.mit;

license and maintainer are required.
