From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-cola: update dependencies and make it work in darwin
Date: Tue, 28 Feb 2023 16:57:12 +0000
Message-ID: <218818.rc1120423549@nixpkgs.nixlore.dev>
In-Reply-To: <218818.patch.6f1d2013c0f6@nixpkgs.nixlore.dev>
References: <218818@nixpkgs.nixlore.dev> <218818.patch.6f1d2013c0f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218818#discussion_r1120423549
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-cola/default.nix b/pkgs/applications/version-management/git-cola/default.nix
> @@ -14,11 +11,23 @@ in buildPythonApplication rec {
> [...]
>  
> -  doCheck = false;
> +  disabledTestPaths = [
> +    "qtpy/"
> +    "contrib/win32"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "cola/inotify.py"
> +  ];

Nice, I didn't know about this feature, but it makes a lot of sense :+1:
