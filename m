From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Tue, 11 Jul 2023 20:34:43 +0000
Message-ID: <242026.rc1260252396@nixpkgs.nixlore.dev>
In-Reply-To: <242026.patch.ca8f54487f6d@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.patch.ca8f54487f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1260252396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse/workers.nix b/nixos/modules/services/matrix/synapse/workers.nix
> @@ -0,0 +1,180 @@
> [...]
> +      type = types.attrsOf workerInstanceType;
> +      default = { };
> +      example = {
> +        "federation_sender1" = {
> +          settings = {
> +            worker_name = "federation_sender1";
> +            worker_app = "synapse.app.generic_worker";
> +

```suggestion
        "federation_sender1" = {
          settings = {
            worker_name = "federation_sender1";
```
we can make the example a bit more on point by removing the default value and it would be cool if we could infer worker_name from the attr name
