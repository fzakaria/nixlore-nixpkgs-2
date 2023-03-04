From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssm-session-manager: Build from source; 1.2.331.0 -> 1.2.398.0
Date: Sat, 04 Mar 2023 02:14:13 +0000
Message-ID: <210082.rc1125219960@nixpkgs.nixlore.dev>
In-Reply-To: <210082.patch.9c00800a68f2@nixpkgs.nixlore.dev>
References: <210082@nixpkgs.nixlore.dev> <210082.patch.9c00800a68f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210082#discussion_r1125219960
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
> @@ -1,51 +1,37 @@
> [...]
> +    sha256 = "MnTiczFdiP9Xn9fkElVp6tPl7K7PWNyOGjsyLnQHreY=";
> +  };
>  
> -  unpackPhase = if stdenv.isDarwin then "unzip $src" else "dpkg-deb -x $src .";
> +  postPatch = ''
> +    mv vendor{,-old}
> +    mv vendor-old/src vendor
> +    rm -r vendor-old

Also you should write the version number into https://github.com/aws/session-manager-plugin/blob/c523002ee02c8b68983ad05042ed52c44d867952/src/version/version.go#L9, so `session-manager-plugin --version` works correctly.
