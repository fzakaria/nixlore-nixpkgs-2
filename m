From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-dash: init at 3.2.0
Date: Wed, 27 Jul 2022 21:48:32 +0000
Message-ID: <183140.rc931609532@nixpkgs.nixlore.dev>
In-Reply-To: <183140.patch.8a8af9429c14@nixpkgs.nixlore.dev>
References: <183140@nixpkgs.nixlore.dev> <183140.patch.8a8af9429c14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183140#discussion_r931609532
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gh-dash/default.nix b/pkgs/tools/misc/gh-dash/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = {
> +    description = "gh extension to display a dashboard with pull requests and issues";
> +    homepage = "https://github.com/dlvhdr/gh-dash";
> +    changelog = "https://github.com/dlvhdr/gh-dash/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ amesgen ];
> +  };

```suggestion
  meta = with lib; {
    description = "gh extension to display a dashboard with pull requests and issues";
    homepage = "https://github.com/dlvhdr/gh-dash";
    changelog = "https://github.com/dlvhdr/gh-dash/releases/tag/${src.rev}";
    license = licenses.mit;
    maintainers = with maintainers; [ amesgen ];
  };
```
