From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Thu, 22 Apr 2021 19:07:18 +0000
Message-ID: <120009.rc618668580@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc618636541@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc618636541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r618668580
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plugincode/default.nix b/pkgs/development/python-modules/plugincode/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  propagatedBuildInputs = [
> +    click
> +    commoncode
> +    pluggy
> +  ];
> +
> +  checkInputs = [
> +    pytest

Missed this one, thanks.

Also added `dontStrip`, because you're right. Closure size didn't change:

```shell
$ nix path-info -Sh ./result # dontStrip = false;
/nix/store/pdw522f5ali0dkn57c423sljc3gxv7ha-python3.8-scancode-toolkit-21.3.31   486.3M
$ nix path-info -Sh ./result # dontStrip = true;
/nix/store/abc2kslllbpl69kqgs6rby6qx96zma41-python3.8-scancode-toolkit-21.3.31   486.3M
```
