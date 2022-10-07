From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geckodriver: update to 0.31.0
Date: Fri, 07 Oct 2022 01:09:53 +0000
Message-ID: <194839.rc989590812@nixpkgs.nixlore.dev>
In-Reply-To: <194839.patch.b72525e1932b@nixpkgs.nixlore.dev>
References: <194839@nixpkgs.nixlore.dev> <194839.patch.b72525e1932b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194839#discussion_r989590812
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
> @@ -1,28 +1,23 @@
> [...]
> -  }).overrideAttrs (_: {
> -    # normally guessed by the url's file extension, force it to unpack properly
> -    unpackCmd = "unzip $curSrc";
> -  });
> +  src = fetchFromGitHub {
> +    owner = "mozilla";
> +    repo = "geckodriver";
> +    rev = "9b5f85c4b61b8add460f56eff9b26071fb7f6c4f";

```suggestion
    rev = "refs/tags/v${version}";
```
