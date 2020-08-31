From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xtreme-Download-Manager: init at 7.2.11
Date: Mon, 31 Aug 2020 23:45:03 +0000
Message-ID: <96861.rc480476369@nixpkgs.nixlore.dev>
In-Reply-To: <96861.patch.b0ec1de8f647@nixpkgs.nixlore.dev>
References: <96861@nixpkgs.nixlore.dev> <96861.patch.b0ec1de8f647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96861#discussion_r480476369
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xtreme-download-manager/default.nix b/pkgs/applications/networking/xtreme-download-manager/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    # with the prefix of lib/
> +    cp target/${name}.jar $out/
> +
> +    # create a wrapper that will automatically set the classpath
> +    # this should be the paths from the dependency derivation
> +    makeWrapper ${jdk11}/bin/java $out/bin/${pname} \
> +          --add-flags "-jar $out/${name}.jar"
> +  '';

needs meta
