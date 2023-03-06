From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colima: patch `sw_vers` on darwin
Date: Mon, 06 Mar 2023 08:58:17 +0000
Message-ID: <219807.rc1126110412@nixpkgs.nixlore.dev>
In-Reply-To: <219807.patch.332073ba4277@nixpkgs.nixlore.dev>
References: <219807@nixpkgs.nixlore.dev> <219807.patch.332073ba4277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219807#discussion_r1126110412
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -31,7 +32,7 @@ buildGoModule rec {
>      '';
>    };
>  
> -  nativeBuildInputs = [ installShellFiles makeWrapper ];
> +  nativeBuildInputs = [ installShellFiles makeWrapper darwin.DarwinTools ];

```suggestion
  nativeBuildInputs = [ installShellFiles makeWrapper ]
    ++ lib.optionals stdenv.isDarwin [ darwin.DarwinTools ];
```
