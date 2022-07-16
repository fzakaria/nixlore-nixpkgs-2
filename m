From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Sat, 16 Jul 2022 14:07:03 +0000
Message-ID: <178258.rc922684002@nixpkgs.nixlore.dev>
In-Reply-To: <178258.rc922682992@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.rc922682992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r922684002
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-NgFNiIg5XC3bkujN3lxET4btZRC5MltHQZdn/TSKLno=";
> +  };
> +
> +  preConfigure = ''
> +      mkdir -p ${placeholder "out"}/share/cpm
> +      cp ${cpm}/share/cpm/CPM.cmake ${placeholder "out"}/share/cpm/CPM_0.35.1.cmake

@AndersonTorres 

`CPM.cmake` is only needed when the configuration with CMake.
During build with make, installation, and after them, `CPM.cmake` is no longer needed.

Could you please tell me where it should be?
