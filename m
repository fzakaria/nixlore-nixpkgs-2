From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Mon, 13 Feb 2023 13:58:27 +0000
Message-ID: <213896.rc1104506016@nixpkgs.nixlore.dev>
In-Reply-To: <213896.rc1104231752@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev> <213896.rc1104231752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#discussion_r1104506016
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -81,6 +81,9 @@ let
>            runHook postInstall
>          '';
>  
> +        # see https://github.com/NixOS/nixpkgs/issues/172752
> +        LC_ALL = "C.UTF-8";

Okay, then the linked issue doesn't affect darwin apparently, as the locale indeed doesn't work:

```
sh: warning: setlocale: LC_ALL: cannot change locale (C.UTF-8): No such file or directory
```

Maybe we can just not set it for darwin then…
