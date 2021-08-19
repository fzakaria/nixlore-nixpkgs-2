From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Thu, 19 Aug 2021 19:25:19 +0000
Message-ID: <133807.rc692418998@nixpkgs.nixlore.dev>
In-Reply-To: <133807.rc689125386@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev> <133807.rc689125386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#discussion_r692418998
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -48,13 +48,19 @@ rec {
>  
>    };
>  
> -  # YAML has been a strict superset of JSON since 1.2
>    yaml = {}:
>      let jsonSet = json {};
>      in jsonSet // {


> This should no longer inherit from `json`.

The typing validation works in the same way for both, that was right. The proposition is to change how the YAML is serialized.
