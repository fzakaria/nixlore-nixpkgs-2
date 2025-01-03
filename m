From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Fri, 03 Jan 2025 10:41:01 +0000
Message-ID: <242084.rc1901663337@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1900915594@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1900915594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1901663337
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -252,9 +252,59 @@ in
> [...]
> +
> +      options = lib.mkOption {
> +         type = lib.types.attrs;
> +         default = {
> +          "no-progress-bar" = true;
> +          "--no-color" = true;
> +          "--compare-checksums" = true;
> +          "--delete" = true;

In this case, you could use this:
```nix
let
  defaultExporterOptions = {
    no-progress-bar = true;
    no-color = true;
    compare-checksums = true;
    delete = true;
  };
in {
  options = {
    services.paperless = {
      exporter.options = lib.mkOption {
        defaultText = lib.generators.toPretty {} defaultExporterOptions;
        # ...
      };
    };
  };

  config = {
    services.paperless.exporter.options = defaultExporterOptions;
  };
}
```
