From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {bintools,cc}-wrapper: don't fallback to version = null
Date: Sun, 19 Feb 2023 18:08:32 +0000
Message-ID: <216992.rc1111295197@nixpkgs.nixlore.dev>
In-Reply-To: <216992.patch.7090651071c9@nixpkgs.nixlore.dev>
References: <216992@nixpkgs.nixlore.dev> <216992.patch.7090651071c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216992#discussion_r1111295197
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -550,8 +550,10 @@ stdenv.mkDerivation {
>      expandResponseParams = "${expand-response-params}/bin/expand-response-params";
>      shell = getBin shell + shell.shellPath or "";
>      gnugrep_bin = if nativeTools then "" else gnugrep;
> +    # stdenv.cc.cc should not be null and we have nothing better
> +    cc = if nativeTools then "" else cc;

```suggestion
    # stdenv.cc.cc should not be null and we have nothing better for now.
    # if the native impure bootstrap is gotten rid of this can become `inherit cc;` again.
    cc = if nativeTools then "" else cc;
```
