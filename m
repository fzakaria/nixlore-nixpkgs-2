From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.protobuf: fix build after updating protobuf to 3.23.4
Date: Fri, 11 Aug 2023 10:09:21 +0000
Message-ID: <248231.rc1291157462@nixpkgs.nixlore.dev>
In-Reply-To: <248231.patch.c0481cec39b5@nixpkgs.nixlore.dev>
References: <248231@nixpkgs.nixlore.dev> <248231.patch.c0481cec39b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248231#discussion_r1291157462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
> @@ -32,6 +34,12 @@ buildPythonPackage {
>        extraPrefix = "";
>        hash = "sha256-a/12C6yIe1tEKjsMxcfDAQ4JHolA8CzkN7sNG8ZspPs=";
>      })
> +  ] ++ lib.optionals (lib.versionAtLeast protobuf.version "3.22") [
> +    # Replace the vendored abseil-cpp with nixpkg's.

```suggestion
    # Replace the vendored abseil-cpp with nixpkgs'
```
