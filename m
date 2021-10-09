From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Sat, 09 Oct 2021 19:44:29 +0000
Message-ID: <139887.rc725528894@nixpkgs.nixlore.dev>
In-Reply-To: <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r725528894
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -1,141 +1,211 @@
> [...]
> +  RSTUDIO_VERSION_MAJOR = lib.versions.major version;
> +  RSTUDIO_VERSION_MINOR = lib.versions.minor version;
> +  RSTUDIO_VERSION_PATCH = lib.versions.patch version;
>  
>    src = fetchFromGitHub {
>      owner = "rstudio";
>      repo = "rstudio";
>      rev = "v${version}";

> updating to the new format gives

You should remove the `v` prefix from the `rev` argument:

```suggestion
    rev = version;
```
