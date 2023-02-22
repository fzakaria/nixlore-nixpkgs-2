From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.notifications-android-tv: init at 1.0.0
Date: Wed, 22 Feb 2023 14:44:55 +0000
Message-ID: <217684.rc1114424586@nixpkgs.nixlore.dev>
In-Reply-To: <217684.patch.566b3e38ab8c@nixpkgs.nixlore.dev>
References: <217684@nixpkgs.nixlore.dev> <217684.patch.566b3e38ab8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217684#discussion_r1114424586
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notifications-android-tv/default.nix b/pkgs/development/python-modules/notifications-android-tv/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, fetchPypi
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {
> +  pname = "notifications-android-tv";
> +  version = "1.0.0";
> +  format = "pyproject";
> +

Upstream only supports [Python 3.8](https://github.com/engrbm87/notifications_android_tv/blob/dev/pyproject.toml#L21). I would like to suggest to follow them.

```suggestion
  format = "pyproject";

  disabled = pythonOlder "3.8";
```
