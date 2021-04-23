From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: fix build on Darwin
Date: Fri, 23 Apr 2021 02:46:14 +0000
Message-ID: <120289.rc618901955@nixpkgs.nixlore.dev>
In-Reply-To: <120289.patch.b552e4ada4f7@nixpkgs.nixlore.dev>
References: <120289@nixpkgs.nixlore.dev> <120289.patch.b552e4ada4f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120289#discussion_r618901955
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notify-py/default.nix b/pkgs/development/python-modules/notify-py/default.nix
> @@ -12,22 +13,27 @@ buildPythonPackage rec {
> [...]
> +    ++ lib.optionals stdenv.isLinux [ alsaUtils libnotify ];
>  
>    checkPhase = ''
>      pytest
>    '';
>  
> +  # Tests search for "afplay" binary which is built in to MacOS and not available in nixpkgs
> +  doCheck = stdenv.isLinux;

This is the best I could come up with. Tests fail when building because MacOS' `afplay` isn't available in `nixpkgs`, but when actually running the result, it works fine. For example, the following works on mac and plays the sound:

```sh
result/bin/notifypy --title test_title --message test_message --applicationName test_app --soundPath doorbell.wav
```

Is there a better way to deal with a binary like `afplay`?
