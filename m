From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Sat, 21 Aug 2021 07:02:56 +0000
Message-ID: <133807.rc693316475@nixpkgs.nixlore.dev>
In-Reply-To: <133807.rc689125386@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev> <133807.rc689125386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#discussion_r693316475
X-GitHub-Login: roberth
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

The issue with inheriting attributes from `json` is that it's not future proof.
We can not assume that future attributes from `json` apply to `yaml` too.
