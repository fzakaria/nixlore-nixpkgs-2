From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: use the same syntax than other packages
Date: Fri, 09 Dec 2022 13:07:18 +0000
Message-ID: <205300.rc1044437010@nixpkgs.nixlore.dev>
In-Reply-To: <205300.patch.265399284d52@nixpkgs.nixlore.dev>
References: <205300@nixpkgs.nixlore.dev> <205300.patch.265399284d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205300#discussion_r1044437010
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
> @@ -539,7 +539,8 @@ let
>        websocket-client = super.websocket-client.overridePythonAttrs(oldAttrs: rec {
>          version = "1.3.1";
>  
> -        src = oldAttrs.src.override {
> +        src = super.fetchPypi {
> +          inherit (oldAttrs) pname;

other fix is use `hash = ` instead of `sha256 = ` but I favor homogenous syntax.
