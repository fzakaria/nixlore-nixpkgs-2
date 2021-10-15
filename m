From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] lib/meta: add getLicenseFromSpdxId function
Date: Fri, 15 Oct 2021 23:47:38 +0000
Message-ID: <141221.rc730174965@nixpkgs.nixlore.dev>
In-Reply-To: <141221.rc729930253@nixpkgs.nixlore.dev>
References: <141221@nixpkgs.nixlore.dev> <141221.rc729930253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141221#discussion_r730174965
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -99,4 +99,33 @@ rec {
> [...]
> +    in licstr:
> +      spdxLicenses.${licstr}
> +      or (let
> +        matchPlus = builtins.match "(.*[^+])\\+" licstr;
> +        licstrNoPlus = builtins.head matchPlus;
> +      in
> +        if matchPlus != null && builtins.hasAttr licstrNoPlus spdxLicenses
> +        then spdxLicenses.${licstrNoPlus}

Taking a closer look, I'm not sure if we should do anything like this. Because this code is just meant to be at translation from a string to a license attribute set in Nix, it shouldn't do any interpreting of what the string means. And this seems to be very hairy, e.g. what if someone specifies `"AFL-2.0+"`, but our license list just specifies the individual versions `"AFL-2.0"`, `"AFL-2.1"` and `"AFL-3.0"`. Now with this current code it would choose `"AFL-2.0"`, even though the others are also AFL-2.0+. But also, this changes the meaning of the license, because `"AFL-2.0"` really means `"AFL-2.0-only"` if I read the spec correctly, which is different than `"AFL-2.0+"` which really means `"AFL-2.0-or-later"`.
