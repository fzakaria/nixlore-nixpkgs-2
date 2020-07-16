From: "bagnaram" <bagnaram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: 1.1.0 -> 2020-07-17
Date: Thu, 16 Jul 2020 13:48:01 +0000
Message-ID: <93196.rc455798969@nixpkgs.nixlore.dev>
In-Reply-To: <93196.rc455479142@nixpkgs.nixlore.dev>
References: <93196@nixpkgs.nixlore.dev> <93196.rc455479142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93196#discussion_r455798969
X-GitHub-Login: bagnaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -66,6 +67,7 @@ pinentryMkDerivation rec {
>    ];
>  
>    configureFlags = [
> +    "--disable-doc" # disabling docs because pinentry doc build is broken

The solution is to to this pinentry generation was that maintainer mode wasn't activated, leaving the `missing` script out of execution. https://autotools.io/automake/maintainer.html
