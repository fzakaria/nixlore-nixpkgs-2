From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: add extension parameter
Date: Tue, 10 Aug 2021 16:08:14 +0000
Message-ID: <133350.rc686129185@nixpkgs.nixlore.dev>
In-Reply-To: <133350.patch.1893e2be4d9e@nixpkgs.nixlore.dev>
References: <133350@nixpkgs.nixlore.dev> <133350.patch.1893e2be4d9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133350#discussion_r686129185
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -13,10 +13,19 @@
> [...]
>  , extraPostFetch ? ""
>  , name ? "source"
> +, # A temporary name of the downloaded file. Can be used to set the
> +  # proper extension of the file.
> +  #
> +  # If empty, use the basename of `url' (or of the first element of
> +  # `urls').
> +  downloadName ? ""

```suggestion
, # Allows to set the extension for the intermediate downloaded
  # file. This can be used as a hint for the unpackCmdHooks to
  # select an appropriate unpacking tool.
  extension ? null
```
