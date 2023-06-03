From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding a frp client and server module with a test
Date: Sat, 03 Jun 2023 12:51:07 +0000
Message-ID: <235419.rc1215502302@nixpkgs.nixlore.dev>
In-Reply-To: <235419.patch.78e92fc63f19@nixpkgs.nixlore.dev>
References: <235419@nixpkgs.nixlore.dev> <235419.patch.78e92fc63f19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235419#discussion_r1215502302
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp-client.nix b/nixos/modules/services/networking/frp-client.nix
> @@ -0,0 +1,82 @@
> [...]
> +    systemd.services = {
> +      frp-client = {
> +        wants = [ "network.target" ];
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        description = "frp client";
> +        serviceConfig = {
> +          DynamicUser = true;

Some hardending options, such as `ProtectSystem = "strict"`, are implied by `DynamicUser = true`.

FYI, `systemd-analyze security your-service` can be used to check the final result.
