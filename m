From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 27 Sep 2022 14:17:27 +0000
Message-ID: <177272.rc981308585@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r981308585
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -207,6 +242,68 @@ let
> [...]
> +  remediate_warning = pkg: let
> +    fullMessage = warning: warning.kind + ": " + warning.message;
> +    urlMessage = warning: let
> +      urls = warning.urls or [];
> +    in
> +      lib.concatMapStringsSep "" (url: "\n  - " + url) urls;
> +
> +    printWarning = warning: "- " + (fullMessage warning) + (urlMessage warning);

```suggestion
    printWarning = warning: "- " + fullMessage warning + urlMessage warning;
```
see above
