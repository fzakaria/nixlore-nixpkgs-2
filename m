From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Sat, 19 Jun 2021 03:53:20 +0000
Message-ID: <97365.rc654743212@nixpkgs.nixlore.dev>
In-Reply-To: <97365.rc539608500@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev> <97365.rc539608500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#discussion_r654743212
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/protege/default.nix b/pkgs/applications/science/logic/protege/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, iconConvTools
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "protege";
> +  version = "5.5.0";
> +
> +  src = fetchzip {

@doronbehar the "blessed" technique suggested in the manual apparently fails to detect the dependency for org.apache.felix:maven-bundle-plugin. As the translation from pom.xml to project-info.json is not fully clear to me, I also went for a direct JAR package.
