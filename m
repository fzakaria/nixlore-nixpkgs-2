From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable flaky tests
Date: Wed, 12 May 2021 16:46:11 +0000
Message-ID: <122716.rc631220022@nixpkgs.nixlore.dev>
In-Reply-To: <122716.patch.037ad0cbfcb1@nixpkgs.nixlore.dev>
References: <122716@nixpkgs.nixlore.dev> <122716.patch.037ad0cbfcb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122716#discussion_r631220022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -39,6 +39,8 @@ buildPythonPackage rec {
>    disabledTests = [
>      "test_gunicorn" # No "examples" directory in pypi distribution.
>      "test_zero_downtime" # No "examples.delayed_response.app" module in pypi distribution.
> +    "test_keep_alive_client_timeout" # flaky
> +    "test_reloader_live" # flaky

```suggestion
    # No "examples" directory in pypi distribution.
    "test_gunicorn"
    "test_zero_downtime"
     # flaky
    "test_keep_alive_client_timeout"
    "test_reloader_live"
```
