From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: fix remote_{read,write} options
Date: Fri, 01 Jan 2021 13:58:29 +0000
Message-ID: <108067.rc550771135@nixpkgs.nixlore.dev>
In-Reply-To: <108067.patch.06414886f19c@nixpkgs.nixlore.dev>
References: <108067@nixpkgs.nixlore.dev> <108067.patch.06414886f19c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108067#discussion_r550771135
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -212,6 +207,32 @@ let
>          Configures the remote write request's TLS settings.
>        '';
>        proxy_url = mkOpt types.str "Optional Proxy URL.";
> +      queue_config = {

Any reason why `queue_config` isn't also being generated using `mkOpt`, with `null` as the default (like `basic_auth` above) instead of an empty attrset?
```suggestion
      queue_config = mkOpt (types.submodule {
        options = {
        # ...
```
