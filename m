From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shot-scraper: init at 1.1.1
Date: Fri, 21 Oct 2022 11:12:07 +0000
Message-ID: <196974.rc1001667122@nixpkgs.nixlore.dev>
In-Reply-To: <196974@nixpkgs.nixlore.dev>
References: <196974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196974#discussion_r1001667122
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shot-scraper/default.nix b/pkgs/development/python-modules/shot-scraper/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, pytestCheckHook
> +, hypothesis
> +, pytest-mock
> +, playwright
> +, pyyaml
> +}:
> +
> +buildPythonPackage rec {

According to the documentation:

> A command-line utility for taking automated screenshots of websites

As it's not a library, it should be handled as a tool. 

```suggestion
python3.pkgs.buildPythonApplication rec {
```

Perhaps move it to `tools/graphics/`
