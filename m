From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] connect-tunnel: init at 12.41.01005
Date: Tue, 12 Oct 2021 17:47:17 +0000
Message-ID: <141373.rc727363610@nixpkgs.nixlore.dev>
In-Reply-To: <141373.patch.491cd5487207@nixpkgs.nixlore.dev>
References: <141373@nixpkgs.nixlore.dev> <141373.patch.491cd5487207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141373#discussion_r727363610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/connect-tunnel/default.nix b/pkgs/applications/networking/connect-tunnel/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    install -Dm 644 version $out/usr/local/Aventail/version
> +    install -Dm 644 cert.pem $out/usr/local/Aventail/cert.pem
> +    cd usr/local/Aventail
> +
> +    install -Dm 644 man/ct.5 $out/usr/local/Aventail/man/ct.5
> +    install -Dm 644 nui/nui.jar $out/usr/local/Aventail/nui/nui.jar
> +    # Todo: should be 4755, but Nix says "Operation not permitted"

You want to set the suid bit, right? You need to create a wrapper for this.
