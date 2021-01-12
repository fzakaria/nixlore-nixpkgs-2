From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amfora: remove unnecessary postInstall phase for darwin
Date: Tue, 12 Jan 2021 22:45:02 +0000
Message-ID: <109142.rc556146186@nixpkgs.nixlore.dev>
In-Reply-To: <109142.patch.5a15487897b4@nixpkgs.nixlore.dev>
References: <109142@nixpkgs.nixlore.dev> <109142.patch.5a15487897b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109142#discussion_r556146186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/amfora/default.nix b/pkgs/applications/networking/browsers/amfora/default.nix
> @@ -13,7 +13,7 @@ buildGoModule rec {
>  
>    vendorSha256 = "0mkk7xxfxxp1w9890mkmag11mzxhy2zmh8v1macpyp1zmzgs21f8";
>  
> -  postInstall = ''
> +  postInstall = lib.optionString (!stdenv.isDarwin) ''

```suggestion
  postInstall = lib.optionalString (!stdenv.isDarwin) ''
```
