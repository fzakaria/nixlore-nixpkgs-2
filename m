From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: various
Date: Sun, 27 Nov 2022 21:09:08 +0000
Message-ID: <203000.rc1033009940@nixpkgs.nixlore.dev>
In-Reply-To: <203000.rc1032908873@nixpkgs.nixlore.dev>
References: <203000@nixpkgs.nixlore.dev> <203000.rc1032908873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203000#discussion_r1033009940
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -87,17 +87,24 @@ let
> [...]
>        removed = name: date: throw "the ${name} terraform provider removed from nixpkgs on ${date}";
>      in
>      lib.optionalAttrs config.allowAliases {
>        b2 = removed "b2" "2022/06";
> +      checkly = license "checkly" "2022/11";
>        checkpoint = removed "checkpoint" "2022/11";
> +      cloudscale = license "cloudscale" "2022/11";
> +      dhall = license "dhall" "2022/11";

GitHub seems to be pedantic about the license formatting. Not sure that's the 80 columns or what.
https://github.com/awakesecurity/terraform-provider-dhall/commit/a00787e90547c6bf2e7e6ad5571d7b304a85aa1e
That fixed it.
```
$ curl -L -s "https://api.github.com/repos/awakesecurity/terraform-provider-dhall/license" | jq -r '.license.spdx_id'
BSD-3-Clause
```

I released a new 0.0.5 which should be up on hashicorp registry in a few minutes. @zowoq if you could re-run a `pkgs/applications/networking/cluster/terraform-providers/update-provider awakesecurity/dhall` that'd be appreciated.


@Mic92 thanks for the notification!
