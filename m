From: "JakDar" <JakDar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zap: fix wrapper always overwritting user config
Date: Wed, 11 Jan 2023 21:53:21 +0000
Message-ID: <164777.rc1067493208@nixpkgs.nixlore.dev>
In-Reply-To: <164777.rc1064203314@nixpkgs.nixlore.dev>
References: <164777@nixpkgs.nixlore.dev> <164777.rc1064203314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164777#discussion_r1067493208
X-GitHub-Login: JakDar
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

Thanks.
I think we can stop now 😅 This looks good enough IMO.
Btw, thanks for showing me the ropes with `writeScriptBin` and `writeShellApplication` ;)
