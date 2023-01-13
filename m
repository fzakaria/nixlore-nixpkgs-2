From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Fri, 13 Jan 2023 11:50:21 +0000
Message-ID: <210423.rc1069318669@nixpkgs.nixlore.dev>
In-Reply-To: <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1069318669
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +95,114 @@ let
>      # An empty string is not a valid relative path, so we need to return a `.` when we have no components
>      (if components == [] then "." else concatStringsSep "/" components);
>  
> +  # Takes a Nix path value and deconstructs it into:
> +  # - root: The filesystem root of the path, generally `/`
> +  # - components: All the path components of the path
> +  #
> +  # This is a bit like `splitString "/" (toString path)` but safer

```suggestion
  # This is similar to `splitString "/" (toString path)` but safer
```
