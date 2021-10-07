From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/multipath: add module for multipath-tools package
Date: Thu, 07 Oct 2021 16:47:24 +0000
Message-ID: <139833.rc724359401@nixpkgs.nixlore.dev>
In-Reply-To: <139833.rc721432807@nixpkgs.nixlore.dev>
References: <139833@nixpkgs.nixlore.dev> <139833.rc721432807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139833#discussion_r724359401
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/multipath.nix b/nixos/modules/services/networking/multipath.nix
> @@ -0,0 +1,575 @@
> [...]
> +      default = [ ];
> +      example = literalExample ''
> +        [
> +          {
> +            vendor = "COMPELNT";
> +            product = "Compellent Vol";
> +            path_checker = tur;
> +            no_path_retry = queue;

Good spot - it's a bit more insidious than that because we do need to ensure that the resulting config has one set of parameters quoted and the other not quoted, so we actually need to do something like this:
```
      example = literalExample ''
        [
          {
            vendor = "\"COMPELNT\"";
            product = "\"Compellent Vol\"";
            path_checker = "tur";
            no_path_retry = "queue";
            max_sectors_kb = 256;
          }, ...
        ]
      '';
```
I'll add that to the patch.  :+1:
