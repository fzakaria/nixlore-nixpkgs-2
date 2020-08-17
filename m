From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.librosa: fix required package pooch
Date: Mon, 17 Aug 2020 16:47:25 +0000
Message-ID: <95605.rc471607143@nixpkgs.nixlore.dev>
In-Reply-To: <95605.patch.84e8bf89fa02@nixpkgs.nixlore.dev>
References: <95605@nixpkgs.nixlore.dev> <95605.patch.84e8bf89fa02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95605#discussion_r471607143
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pooch/default.nix b/pkgs/development/python-modules/pooch/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      and not decompress \
> +      and not decompress_fails \
> +      and not extractprocessor_fails \
> +      and not processors \
> +      and not processors \
> +      and not processor_multiplefiles \
> +      and not processor_multiplefiles \
> +      and not integration"

pytest will match if it's part of a substring, you can clean this up a little
```suggestion
    pytest -v -k "not pooch_custom_url \
      and not pooch_download \
      and not pooch_logging_level \
      and not pooch_update \
      and not pooch_corrupted \
      and not check_availability \
      and not downloader \
      and not test_fetch \
      and not decompress \
      and not extractprocessor_fails \
      and not processor \
      and not integration"
```
