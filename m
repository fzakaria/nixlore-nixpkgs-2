From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: Make disabling guiSupport easier
Date: Sun, 21 Mar 2021 09:09:50 +0000
Message-ID: <117022.rc598246993@nixpkgs.nixlore.dev>
In-Reply-To: <117022.rc598119800@nixpkgs.nixlore.dev>
References: <117022@nixpkgs.nixlore.dev> <117022.rc598119800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117022#discussion_r598246993
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
> @@ -95,6 +94,7 @@ in stdenv.mkDerivation rec {
>      "--disable-carbon_check"
>      "--disable-gtktest"
>    ]
> +    ++ lib.optional (guiSupport == "gtk2" || guiSupport == "gtk3") "--enable-gui=${guiSupport}"

> Is that formatting right? It looks off to me.

Do you mean indentation? I checked that it evaluates with `guiSupport = false;`.
