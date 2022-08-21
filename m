From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdepim-runtime: use XOAUTH2 SASL plugin from libkgapi
Date: Sun, 21 Aug 2022 02:00:49 +0000
Message-ID: <177410.rc950774022@nixpkgs.nixlore.dev>
In-Reply-To: <177410.patch.2ce44bee92bb@nixpkgs.nixlore.dev>
References: <177410@nixpkgs.nixlore.dev> <177410.patch.2ce44bee92bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177410#discussion_r950774022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdepim-runtime/default.nix b/pkgs/applications/kde/kdepim-runtime/default.nix
> @@ -23,4 +23,7 @@ mkDerivation {
>      pimcommon libkgapi libsecret
>      qca-qt5 qtkeychain qtnetworkauth qtspeech qtxmlpatterns
>    ];
> +  qtWrapperArgs = [
> +    "--prefix SASL_PATH : ${cyrus_sasl}/lib/sasl2:${libkgapi}/lib/sasl2"

```suggestion
    "--prefix SASL_PATH : ${lib.makeSearchPath "lib/sasl2" [ cyrus_sasl libkgapi]}
```
