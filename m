From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: disable CGO, set ldflags
Date: Wed, 05 Jan 2022 00:07:07 +0000
Message-ID: <153345.rc778466459@nixpkgs.nixlore.dev>
In-Reply-To: <153345.patch.ffb5db769bd2@nixpkgs.nixlore.dev>
References: <153345@nixpkgs.nixlore.dev> <153345.patch.ffb5db769bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153345#discussion_r778466459
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -14,6 +14,9 @@ let
>        version = data.version;
>        subPackages = [ "." ];
>        doCheck = false;
> +      # https://github.com/hashicorp/terraform-provider-scaffolding/blob/main/.goreleaser.yml

Pin URL (press `Y` on that Github page to get a stable link), write explicit motivation in addition to the link, like:
```suggestion
      # Upstream says:
      # > goreleaser does not work with CGO
      
      # from: https://github.com/hashicorp/terraform-provider-scaffolding/blob/a8ac8375a7082befe55b71c8cbb048493dd220c2/.goreleaser.yml
```
