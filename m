From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sat, 05 Feb 2022 13:07:35 +0000
Message-ID: <131891.rc800056059@nixpkgs.nixlore.dev>
In-Reply-To: <131891.r873926567@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.r873926567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800056059
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-application/default.nix b/pkgs/build-support/make-darwin-application/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "CFBundleExecutable" = name;
> +    "CFBundleIconFile" = "${name}.icns";
> +    "CFBundleIdentifier" = "org.nixos.${name}";
> +    "CFBundleInfoDictionaryVersion" = "6.0";
> +    "CFBundleName" = name;
> +    "CFBundlePackageType" = "APPL";
> +    "CFBundleShortVersionString" = version;
> +    "CFBundleSignature" = "???";

Does this mean the bundle is never signed and is there an impact on performance because of this? IIRC from Catalina forward there's a startup penalty for unsigned executables?
