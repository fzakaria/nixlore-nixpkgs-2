From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Mon, 23 Aug 2021 22:30:21 +0000
Message-ID: <133807.rc694351579@nixpkgs.nixlore.dev>
In-Reply-To: <133807.rc689125386@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev> <133807.rc689125386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#discussion_r694351579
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

By specification json is a subset of yaml. That way was right according to the specification. This PR is just to generate a YAMLish syntax. JSON as YAML works, software understand it but sometimes you want to generate dotfiles and its a bit harder to grasp what is going on compared to the documentation of the upstream software.
