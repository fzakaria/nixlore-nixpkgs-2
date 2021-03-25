From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add new Google Cloud image for the current release
Date: Thu, 25 Mar 2021 21:04:58 +0000
Message-ID: <117021.rc601838712@nixpkgs.nixlore.dev>
In-Reply-To: <117021.rc599017823@nixpkgs.nixlore.dev>
References: <117021@nixpkgs.nixlore.dev> <117021.rc599017823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117021#discussion_r601838712
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/gce-images.nix b/nixos/modules/virtualisation/gce-images.nix
> @@ -5,5 +5,13 @@ let self = {
>    "17.03" = "gs://nixos-cloud-images/nixos-image-17.03.1082.4aab5c5798-x86_64-linux.raw.tar.gz";
>    "18.03" = "gs://nixos-cloud-images/nixos-image-18.03.132536.fdb5ba4cdf9-x86_64-linux.raw.tar.gz";
>    "18.09" = "gs://nixos-cloud-images/nixos-image-18.09.1228.a4c4cbb613c-x86_64-linux.raw.tar.gz";
> -  latest = self."18.09";
> +
> +  # This format will be handled by the upcoming NixOPS 2.0 release.
> +  # The old images based on a GS object are deprecated.

@AmineChikhaoui not sure I understand: you want to make listing of objects in the bucket possible for everyone? If so, I think [this](https://cloud.google.com/storage/docs/access-control/making-data-public#buckets) is how oyu do that.

Both the `nixos-images` and the `nixos-cloud-images` buckets allow that, so if you have access to those, you could also look how they do it.
