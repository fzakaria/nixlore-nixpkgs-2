From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Start dropping Python 2
Date: Tue, 12 Oct 2021 20:41:38 +0000
Message-ID: <141293.rc727488604@nixpkgs.nixlore.dev>
In-Reply-To: <141293.patch.7e6d80740d01@nixpkgs.nixlore.dev>
References: <141293@nixpkgs.nixlore.dev> <141293.patch.7e6d80740d01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141293#discussion_r727488604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -308,7 +305,7 @@ let
>  
>        # This is to ensure expansion of $out.
>        libExecPath="${libExecPath}"
> -      ${python2}/bin/python2 build/linux/unbundle/replace_gn_files.py --system-libraries ${toString gnSystemLibraries}
> +      ${python3}/bin/python3 build/linux/unbundle/replace_gn_files.py --system-libraries ${toString gnSystemLibraries}

```suggestion
      python3 build/linux/unbundle/replace_gn_files.py --system-libraries ${toString gnSystemLibraries}
```

shouldn't this be enough because it is in nativeBuildInputs?
