From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Add gmediarender service
Date: Fri, 13 Jan 2023 14:41:11 +0000
Message-ID: <210469.rc1069539414@nixpkgs.nixlore.dev>
In-Reply-To: <210469.patch.f7668dceb7a8@nixpkgs.nixlore.dev>
References: <210469@nixpkgs.nixlore.dev> <210469.patch.f7668dceb7a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210469#discussion_r1069539414
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gmediarender.nix b/nixos/modules/services/audio/gmediarender.nix
> @@ -0,0 +1,90 @@
> [...]
> +      services.gmediarender = {
> +        after = [ "network-online.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        description = "gmediarender server daemon";
> +        serviceConfig = {
> +          DynamicUser = true;
> +          User = "gmediarender";
> +          Group = "audio";

better:
```suggestion
          Group = "gmediarender";
          SupplementaryGroups = [ "audio" ];
```
otherwise we can leave files in the filesystem with wider permissions than expected.
