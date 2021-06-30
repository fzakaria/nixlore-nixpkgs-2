From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: virt-manager: enable aarch64-darwin
Date: Wed, 30 Jun 2021 23:56:21 +0000
Message-ID: <128767.rc661882707@nixpkgs.nixlore.dev>
In-Reply-To: <128767.patch.2b9dc5de8fd6@nixpkgs.nixlore.dev>
References: <128767@nixpkgs.nixlore.dev> <128767.patch.2b9dc5de8fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128767#discussion_r661882707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -33,8 +33,8 @@ python3Packages.buildPythonApplication rec {
>    ] ++ optional spiceSupport spice-gtk;
>  
>    propagatedBuildInputs = with python3Packages; [
> -    pygobject3 ipaddress libvirt libxml2 requests cdrtools
> -  ];
> +    pygobject3 ipaddress libvirt libxml2 requests 
> +  ] ++ lib.optional stdenv.isLinux cdrtool;

```suggestion
  ] ++ lib.optional stdenv.isLinux cdrtools;
```
