From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Sat, 11 Sep 2021 13:46:33 +0000
Message-ID: <136233.rc706615265@nixpkgs.nixlore.dev>
In-Reply-To: <136233.patch.f0796912bc16@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.patch.f0796912bc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r706615265
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/owncast/default.nix b/pkgs/servers/owncast/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  vendorSha256 = "sha256-bH2CWIgpOS974/P98n0R9ebGTJ0YoqPlH8UmxSYNHeM=";
> +
> +  propagatedBuildInputs = [ ffmpeg ];
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  postInstall = ''

You should include the `static/` and `webroot/` directories in the package as they are needed at runtime.
