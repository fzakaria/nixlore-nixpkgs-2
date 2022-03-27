From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlassian-bamboo: init at 8.1.3
Date: Sun, 27 Mar 2022 10:16:56 +0000
Message-ID: <164931.rc835884120@nixpkgs.nixlore.dev>
In-Reply-To: <164931.patch.8dce4f940e2b@nixpkgs.nixlore.dev>
References: <164931@nixpkgs.nixlore.dev> <164931.patch.8dce4f940e2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164931#discussion_r835884120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/atlassian/bamboo.nix b/pkgs/servers/atlassian/bamboo.nix
> @@ -0,0 +1,38 @@
> [...]
> +assert withMysql -> (mysql_jdbc != null);
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "atlassian-bamboo";
> +  version = "8.1.3";
> +
> +  src = fetchurl {
> +    url = "https://product-downloads.atlassian.com/software/bamboo/downloads/${pname}-${version}.tar.gz";

```suggestion
    url = "https://product-downloads.atlassian.com/software/bamboo/downloads/atlassian-bamboo-${version}.tar.gz";
```
