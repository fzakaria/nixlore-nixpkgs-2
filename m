From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: fix jitsi
Date: Tue, 14 Jun 2022 16:05:01 +0000
Message-ID: <177648.rc897018292@nixpkgs.nixlore.dev>
In-Reply-To: <177648.rc896949359@nixpkgs.nixlore.dev>
References: <177648@nixpkgs.nixlore.dev> <177648.rc896949359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177648#discussion_r897018292
X-GitHub-Login: linsui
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

I thought it's better to verdor it. I don't want to tell element.io every time I use jitsi. I guess it's compiled from https://github.com/jitsi/jitsi-meet/blob/master/modules/API/external/external_api.js.
