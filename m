From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: vendorSha256 -> vendorHash
Date: Fri, 22 Sep 2023 08:29:13 +0000
Message-ID: <256517.rc1334066690@nixpkgs.nixlore.dev>
In-Reply-To: <256517.patch.0188e42d0a92@nixpkgs.nixlore.dev>
References: <256517@nixpkgs.nixlore.dev> <256517.patch.0188e42d0a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256517#discussion_r1334066690
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/1_24/default.nix b/pkgs/applications/networking/cluster/k3s/1_24/default.nix
> @@ -170,7 +170,7 @@ let
>      version = k3sVersion;
>  
>      src = k3sRepo;
> -    vendorSha256 = k3sVendorSha256;
> +    vendorHash = k3sVendorSha256;

It would also be best to replace `k3sVendorSha256`, which already defaults to `lib.fakeHash`, with `k3sVendorHash`.
