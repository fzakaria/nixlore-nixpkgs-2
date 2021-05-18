From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webssh: init at 1.5.3
Date: Tue, 18 May 2021 12:12:18 +0000
Message-ID: <122559.rc634317081@nixpkgs.nixlore.dev>
In-Reply-To: <122559.patch.edca5eb7ff6e@nixpkgs.nixlore.dev>
References: <122559@nixpkgs.nixlore.dev> <122559.patch.edca5eb7ff6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122559#discussion_r634317081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8647,6 +8647,8 @@ in {
>  
>    websockify = callPackage ../development/python-modules/websockify { };
>  
> +  webssh = disabledIf (!isPy3k) (callPackage ../development/python-modules/webssh { });

```suggestion
  webssh = callPackage ../development/python-modules/webssh { };
```

Python 2 packages are now in a separate file.
