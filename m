From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Wed, 01 Mar 2023 19:16:17 +0000
Message-ID: <216864.rc1122198084@nixpkgs.nixlore.dev>
In-Reply-To: <216864.patch.b96226578e84@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev> <216864.patch.b96226578e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#discussion_r1122198084
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -155,6 +162,8 @@ stdenv.mkDerivation rec {
>      MACOSX_DEPLOYMENT_TARGET=10.16
>    '';
>  
> +  cmakeBuildType = if withDebugInfo then "RelWithDebInfo" else "Release";

separatedebuginfo already adds -g to compiler flags https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/separate-debug-info.sh#L3 so I don't think this makes a difference. (but if there is we could add the logic there or in the cmake setup hook)
