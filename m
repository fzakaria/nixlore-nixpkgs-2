From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] collectd: clean up building with custom plugins
Date: Mon, 16 Aug 2021 20:34:39 +0000
Message-ID: <134352.rc689841061@nixpkgs.nixlore.dev>
In-Reply-To: <134352.patch.4dacd7461fa6@nixpkgs.nixlore.dev>
References: <134352@nixpkgs.nixlore.dev> <134352.patch.4dacd7461fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134352#discussion_r689841061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
> @@ -46,299 +49,90 @@ let
> [...]
> +    curl.buildInputs = [ curl ];
> +    curl_json.buildInputs = [ curl yajl ];
> +    curl_xml.buildInputs = [ curl libxml2 ];
> +    dbi.buildInputs = [ libdbi ];
> +    disk.buildInputs = lib.optionals stdenv.isLinux [
> +      udev
> +    ] ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.IOKit

```suggestion
      IOKit
```
