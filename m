From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adb-enhanced: init at 2.5.9
Date: Sat, 20 Feb 2021 23:12:41 +0000
Message-ID: <113839.rc579721665@nixpkgs.nixlore.dev>
In-Reply-To: <113839.patch.5590b2bacd48@nixpkgs.nixlore.dev>
References: <113839@nixpkgs.nixlore.dev> <113839.patch.5590b2bacd48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113839#discussion_r579721665
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adb-enhanced/default.nix b/pkgs/development/python-modules/adb-enhanced/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  propagatedBuildInputs = [ psutil docopt ];
> +
> +  # Disable tests because they require a dedicated android emulator
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "psutil" "docopt" ];
> +  meta = with lib; {
> +    description = "Wrapper around adb to trigger various scenarios like screen rotation, battery saver mode, data saver mode, doze mode, permission grant/revocation";

Keep it simple. Also, using `adb wrapper` suggests that `adb` from `android-tools` is used under hood which is not the case.

```suggestion
    description = "Tool for Android testing and development";
```

Use `longDescription` for multi-line and additional information.
