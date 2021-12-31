From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Fri, 31 Dec 2021 06:44:45 +0000
Message-ID: <140364.rc776938114@nixpkgs.nixlore.dev>
In-Reply-To: <140364.rc776891352@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev> <140364.rc776891352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#discussion_r776938114
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
> @@ -0,0 +1,67 @@
> [...]
> +    jre = result;
> +    home = result;
> +  };
> +
> +  meta = with lib; {
> +    license = licenses.gpl2Classpath;
> +    description = "${brand-name}, prebuilt OpenJDK binary";
> +    platforms = [ "x86_64-darwin" ]; # some inherit jre.meta.platforms

We should able to filter packages by platform without building it.  Since `version` or other attributes are evaluated lazily, the error is not thrown until the build time. Therefore, we should list actually supported platforms in `platforms` rather than relying on errors on the build time.

Because I don't have M1 Macs, I'm hesitating to add `aarch64-darwin` to `platforms`.
