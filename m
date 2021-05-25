From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Tue, 25 May 2021 08:08:14 +0000
Message-ID: <118348.rc638554547@nixpkgs.nixlore.dev>
In-Reply-To: <118348.patch.82af88c108f4@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev> <118348.patch.82af88c108f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#discussion_r638554547
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,lib,share}
> +    unzip server/build/distributions/server.zip -d buildoutput
> +
> +    install buildoutput/server/bin/* $out/bin
> +    install buildoutput/server/lib/* $out/lib
> +    install buildoutput/server/licenseReport.html $out/share

Have you checked if the `install`ed files have correct permissions? Otherwise it should probably be easy to adjust them here.
