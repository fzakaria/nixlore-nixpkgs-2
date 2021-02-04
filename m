From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: 0.11.0 -> 0.12.0
Date: Thu, 04 Feb 2021 20:14:35 +0000
Message-ID: <111846.rc570514886@nixpkgs.nixlore.dev>
In-Reply-To: <111846.patch.6acddf8d0104@nixpkgs.nixlore.dev>
References: <111846@nixpkgs.nixlore.dev> <111846.patch.6acddf8d0104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111846#discussion_r570514886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
> @@ -7,53 +7,31 @@
> [...]
> -  rev = "056fb54a703ef5b5194ce112cbbdd8fb53dbb1ea";
> -  sha256 = "0hd794wrz29nh89lfnq67w1rc23sg085rqf1agwlgpqycns2djl9";
> -
> +  version = "0.12.0";
> +  pname = "gonic-${version}";
> +in
> +buildGoModule {
> +  inherit pname version;

```suggestion
buildGoModule rec {
  pname = "gonic";
  version = "0.12.0";
```
