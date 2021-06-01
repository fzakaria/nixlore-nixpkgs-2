From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pferd: init at 3.0.1
Date: Tue, 01 Jun 2021 12:38:55 +0000
Message-ID: <125210.rc643063584@nixpkgs.nixlore.dev>
In-Reply-To: <125210.patch.793616b5e65a@nixpkgs.nixlore.dev>
References: <125210@nixpkgs.nixlore.dev> <125210.patch.793616b5e65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125210#discussion_r643063584
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pferd/default.nix b/pkgs/tools/misc/pferd/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, aiohttp
> +, beautifulsoup4
> +, rich
> +, keyring
> +, certifi
> +}:
> +
> +buildPythonApplication rec {

Please use `python3.pkgs.buildPythonApplication` and adjust the inputs. This allows to override dependencies.

```suggestion
python3.pkgs.buildPythonApplication rec {
```
