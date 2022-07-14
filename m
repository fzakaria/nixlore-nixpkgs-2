From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: add cmake builder, protobuf3_2{0,1}: init
Date: Thu, 14 Jul 2022 18:07:16 +0000
Message-ID: <169497.rc921439325@nixpkgs.nixlore.dev>
In-Reply-To: <169497.patch.b35b2335da96@nixpkgs.nixlore.dev>
References: <169497@nixpkgs.nixlore.dev> <169497.patch.b35b2335da96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169497#discussion_r921439325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
> @@ -0,0 +1,108 @@
> [...]
> +      chmod -R a+w third_party/
> +
> +      ln -s ../googletest third_party/gmock/gtest
> +      ln -s ../gmock third_party/googletest/googlemock
> +      ln -s $(pwd)/third_party/googletest third_party/googletest/googletest
> +    '' + lib.optionalString stdenv.isDarwin ''
> +      substituteInPlace src/google/protobuf/testing/googletest.cc \
> +      --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'

```suggestion
        --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'
```
