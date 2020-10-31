From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlsec: fix build on macOS
Date: Sat, 31 Oct 2020 16:07:44 +0000
Message-ID: <101319.rc515511628@nixpkgs.nixlore.dev>
In-Reply-To: <101319.patch.35ad59a0cab4@nixpkgs.nixlore.dev>
References: <101319@nixpkgs.nixlore.dev> <101319.patch.35ad59a0cab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101319#discussion_r515511628
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xmlsec/default.nix b/pkgs/development/libraries/xmlsec/default.nix
> @@ -16,6 +16,7 @@ stdenv.mkDerivation {
>  
>    patches = [
>      ./lt_dladdsearchdir.patch
> +    ./remove_bsd_base64_decode_flag.patch
>    ];

I think this patch is darwin-especific. Would you mind updating this bit?
```suggestion
  patches = [
    ./lt_dladdsearchdir.patch
  ] ++ stdenv.lib.optionals stdenv.isDarwin [ ./remove_bsd_base64_decode_flag.patch ];
```
besides that, lgtm.
