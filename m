From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: disable CGO, set ldflags
Date: Mon, 03 Jan 2022 20:58:01 +0000
Message-ID: <153345.rc777700761@nixpkgs.nixlore.dev>
In-Reply-To: <153345.patch.ffb5db769bd2@nixpkgs.nixlore.dev>
References: <153345@nixpkgs.nixlore.dev> <153345.patch.ffb5db769bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153345#discussion_r777700761
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -14,6 +14,9 @@ let
>        version = data.version;
>        subPackages = [ "." ];
>        doCheck = false;
> +      # https://github.com/hashicorp/terraform-provider-scaffolding/blob/main/.goreleaser.yml
> +      CGO_ENABLED = 0;
> +      ldflags = [ "-s" "-w" "-X main.version=${data.version}" "-X main.commit=${data.rev}" ];

Even if some upstreams don't set these `ldflags` I don't see them causing any problems.
