From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdepim-runtime: use XOAUTH2 SASL plugin from libkgapi
Date: Fri, 09 Sep 2022 13:44:51 +0000
Message-ID: <177410.rc967089620@nixpkgs.nixlore.dev>
In-Reply-To: <177410.rc962205634@nixpkgs.nixlore.dev>
References: <177410@nixpkgs.nixlore.dev> <177410.rc962205634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177410#discussion_r967089620
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdepim-runtime/default.nix b/pkgs/applications/kde/kdepim-runtime/default.nix
> @@ -23,4 +23,7 @@ mkDerivation {
>      pimcommon libkgapi libsecret
>      qca-qt5 qtkeychain qtnetworkauth qtspeech qtxmlpatterns
>    ];
> +  qtWrapperArgs = [
> +    "--prefix SASL_PATH : ${lib.makeSearchPath "lib/sasl2" [ cyrus_sasl libkgapi ]}"

Yeah, you are right. Will fix it now.
