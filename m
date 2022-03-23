From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: autoPatchelfHook / fixDarwinDylibNames only on Linux / Darwin
Date: Wed, 23 Mar 2022 02:22:44 +0000
Message-ID: <163924.rc832787531@nixpkgs.nixlore.dev>
In-Reply-To: <163924.patch.d2f268745a44@nixpkgs.nixlore.dev>
References: <163924@nixpkgs.nixlore.dev> <163924.patch.d2f268745a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163924#discussion_r832787531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl source;
>  
> -  nativeBuildInputs = [ autoPatchelfHook ] ++ (if stdenv.isDarwin then [ unzip ] else [ dpkg ]);
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook ] ++ (if stdenv.isDarwin then [ unzip ] else [ dpkg ]);

```suggestion
  nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook dpkg ]
    ++ lib.optionals stdenv.isDarwin [ unzip ];
```
