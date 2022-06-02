From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: allow go version override in mkProvider
Date: Thu, 02 Jun 2022 14:01:59 +0000
Message-ID: <175943.rc887988891@nixpkgs.nixlore.dev>
In-Reply-To: <175943.patch.820df371d914@nixpkgs.nixlore.dev>
References: <175943@nixpkgs.nixlore.dev> <175943.patch.820df371d914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175943#discussion_r887988891
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -19,10 +19,11 @@ let
>       , vendorSha256 ? throw "vendorSha256 missing: please use `buildGoModule`" /* added 2022/01 */
>       , deleteVendor ? false
>       , proxyVendor ? false
> +     , localBuildGoModule ? buildGoModule

`local` may be a bit misleading to use for this when `nixpkgs` has things like `runCommandLocal`, `preferLocalBuild`, etc.


```suggestion
     , mkProviderGoModule ? buildGoModule
```
