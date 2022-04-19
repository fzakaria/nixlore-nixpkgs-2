From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: fix setuptools-61 breaking change
Date: Tue, 19 Apr 2022 11:57:43 +0000
Message-ID: <169221.rc852966387@nixpkgs.nixlore.dev>
In-Reply-To: <169221.rc852957080@nixpkgs.nixlore.dev>
References: <169221@nixpkgs.nixlore.dev> <169221.rc852957080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169221#discussion_r852966387
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -35,11 +35,21 @@ python3.pkgs.buildPythonApplication rec {
>      pygobject3 ipaddress libvirt libxml2 requests cdrtools
>    ];
>  
> -  patchPhase = ''
> +  prePatch = ''

ah ok. In this case it doesn't touch anything the patch (single line change) touches. But I get your point and will watch out for it in the future :+1:
