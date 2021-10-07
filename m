From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 0.32.1 -> 0.33.1
Date: Thu, 07 Oct 2021 08:50:13 +0000
Message-ID: <140769.rc723979077@nixpkgs.nixlore.dev>
In-Reply-To: <140769.rc723602705@nixpkgs.nixlore.dev>
References: <140769@nixpkgs.nixlore.dev> <140769.rc723602705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140769#discussion_r723979077
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/open-policy-agent/default.nix b/pkgs/development/tools/open-policy-agent/default.nix
> @@ -1,26 +1,58 @@
> [...]
>    vendorSha256 = null;
>  
>    subPackages = [ "." ];
>  
>    ldflags = [ "-s" "-w" "-X github.com/open-policy-agent/opa/version.Version=${version}" ];
>  
> +  preBuild = lib.optionalString (tags != [ ]) ''
> +    buildFlagsArray+=("-tags=${lib.concatStringsSep " " tags}")

Ah I thought I looked in buildGoModule for that :upside_down_face:
