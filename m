From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] collectd: clean up building with custom plugins
Date: Mon, 16 Aug 2021 20:34:29 +0000
Message-ID: <134352.rc689840961@nixpkgs.nixlore.dev>
In-Reply-To: <134352.patch.4dacd7461fa6@nixpkgs.nixlore.dev>
References: <134352@nixpkgs.nixlore.dev> <134352.patch.4dacd7461fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134352#discussion_r689840961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
> @@ -46,299 +49,90 @@ let
> [...]
> -    zookeeper = {};
> +    amqp.buildInputs = [
> +      yajl
> +    ] ++ lib.optionals stdenv.isLinux [ rabbitmq-c ];
> +    apache.buildInputs = [ curl ];
> +    ascent.buildInputs = [ curl libxml2 ];
> +    battery.buildInputs = lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.IOKit

```suggestion
      IOKit
```
Please do ``imherit (darwin.apple_sdk.frameworks) IOKit`` in the top level call.
