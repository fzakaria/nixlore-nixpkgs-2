From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura needs updated to 5.1
Date: Thu, 25 Aug 2022 08:59:05 +0000
Message-ID: <186570.c1226980543@nixpkgs.nixlore.dev>
In-Reply-To: <186570@nixpkgs.nixlore.dev>
References: <186570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186570#issuecomment-1226980543
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently have arcus building + made a replacement for conan's CMakeDeps generator which generates the same config/target files for an existing built package that conan would have built.

Looks something like this in practice:

```
  buildInputs = [
    (withConanCMakeDeps {package = clipper; pkg_name = "clipper"; lib_search="polyclipping";})
    arcus
    (withConanCMakeDeps {package = stb; extra_includes="include/stb/"; })
    protobuf
    (withConanCMakeDeps {package = rapidjson;})
    (withConanCMakeDeps {package = boost.dev;pkg_name = "Boost";})
    zlib
  ];
```

It's a bit hacky but it seems to work.

Got as far as cura successfully building but have to debug some issues at runtime.
