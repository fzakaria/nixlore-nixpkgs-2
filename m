From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Apache HTTPD module - structrured configuration
Date: Sun, 04 Apr 2021 13:09:10 +0000
Message-ID: <118437.rc606799758@nixpkgs.nixlore.dev>
In-Reply-To: <118437.rc606793174@nixpkgs.nixlore.dev>
References: <118437@nixpkgs.nixlore.dev> <118437.rc606793174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118437#discussion_r606799758
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd2/separate.nix b/nixos/modules/services/web-servers/apache-httpd2/separate.nix
> @@ -0,0 +1,48 @@
> +{ lib }:
> +with lib;
> +rec {
> +  runtimeDir = "/run/httpd";
> +
> +  configParser = config:

A hack-ish way could be:
```nix
[
  {
    RequireAny."" = {
      stuffHere = 5;
    };
  }
]
```
apache should just ignore the extra space, but I'm not sure I haven't tested it
