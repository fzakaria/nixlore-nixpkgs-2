From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zap: fix wrapper always overwritting user config
Date: Tue, 10 Jan 2023 23:05:52 +0000
Message-ID: <164777.rc1066430414@nixpkgs.nixlore.dev>
In-Reply-To: <164777.rc1064203314@nixpkgs.nixlore.dev>
References: <164777@nixpkgs.nixlore.dev> <164777.rc1064203314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164777#discussion_r1066430414
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
> @@ -1,7 +1,25 @@
> [...]
> -stdenv.mkDerivation rec {
> +let
>    pname = "zap";
> +  # From https://github.com/zaproxy/zaproxy/blob/master/zap/src/main/java/org/parosproxy/paros/Constant.java
> +  version_tag = "2010000";
> +  # Copying config and adding version tag before first use to avoid permission
> +  # issues if zap tries to copy config on it's own.
> +  runner = writeScriptBin "zap" ''

> I don't see any magic that would accept JAVA_HOME=jre outside of the script text.

my bad the tricks is only for mkDerivation

> If you mean getting rid of `substituteInPlace`

For removing `substituteInPlace` if you inverse the dependencies you will be able to use string interpolation with `${original_zap}`. Anyway you greatly improved zap :)
