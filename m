From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: fix also .so names in darwin
Date: Fri, 27 Oct 2023 10:25:15 +0000
Message-ID: <202575.rc1374372009@nixpkgs.nixlore.dev>
In-Reply-To: <202575.rc1243668516@nixpkgs.nixlore.dev>
References: <202575@nixpkgs.nixlore.dev> <202575.rc1243668516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202575#discussion_r1374372009
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh b/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
> @@ -36,5 +36,5 @@ fixDarwinDylibNames() {
>  
>  fixDarwinDylibNamesIn() {
>      local dir="$1"
> -    fixDarwinDylibNames $(find "$dir" -name "*.dylib")
> +    fixDarwinDylibNames $(find "$dir" -name "*.dylib" -o -name "*.so")

I think we still want to match a bare `.so` though?

```suggestion
    fixDarwinDylibNames $(find "$dir" -name "*.dylib" -o -name "*.so" -o -name "*.so.*")
```
