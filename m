From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: fix jitsi
Date: Tue, 14 Jun 2022 15:07:54 +0000
Message-ID: <177648.rc896949359@nixpkgs.nixlore.dev>
In-Reply-To: <177648.patch.89665c944a85@nixpkgs.nixlore.dev>
References: <177648@nixpkgs.nixlore.dev> <177648.patch.89665c944a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177648#discussion_r896949359
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
> @@ -31,6 +32,11 @@ mkYarnPackage rec {
>      sha256 = pinData.webSrcHash;
>    };
>  
> +  jitsi_external_api = fetchurl {
> +    url = "https://meet.element.io/libs/external_api.min.js";

url without versions are likely asking for troubles.
