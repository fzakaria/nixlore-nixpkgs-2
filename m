From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oath-toolkit: fix darwin build by disabling pam
Date: Thu, 15 Jul 2021 21:55:09 +0000
Message-ID: <130301.rc670830685@nixpkgs.nixlore.dev>
In-Reply-To: <130301.patch.8f92483bf6c7@nixpkgs.nixlore.dev>
References: <130301@nixpkgs.nixlore.dev> <130301.patch.8f92483bf6c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130301#discussion_r670830685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/oath-toolkit/default.nix b/pkgs/tools/security/oath-toolkit/default.nix
> @@ -16,6 +17,8 @@ in stdenv.mkDerivation rec {
>  
>    buildInputs = [ securityDependency ];
>  
> +  configureFlags = lib.optional stdenv.isDarwin [ "--disable-pam" ];

```suggestion
  configureFlags = lib.optionals stdenv.isDarwin [ "--disable-pam" ];
```
