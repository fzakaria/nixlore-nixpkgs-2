From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slack-bolt: init at 1.16.1
Date: Wed, 04 Jan 2023 15:39:47 +0000
Message-ID: <208906.rc1061614691@nixpkgs.nixlore.dev>
In-Reply-To: <208906.patch.e35d6ad9e2ad@nixpkgs.nixlore.dev>
References: <208906@nixpkgs.nixlore.dev> <208906.patch.e35d6ad9e2ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208906#discussion_r1061614691
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slack-bolt/default.nix b/pkgs/development/python-modules/slack-bolt/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  # patch out pytest-runner
> +  preBuild = ''
> +    sed -i '/pytest-runner/d' ./setup.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "A framework to build Slack apps using Python ";

More of an opinionated change, expect the whitespace which should be removed at the end.

```suggestion
    description = "A framework to build Slack apps";
```
