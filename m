From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Wed, 14 Sep 2022 17:06:13 +0000
Message-ID: <188187.c1247061832@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1247061832
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried adding the files in the dependencies/Vulkan-Headers directory and I tried applying this patch
```bash
postPatch = ''
  sed -i 's:include_directories(\"dependencies/Vulkan-Headers/include\"):find_package(Vulkan REQUIRED):g' CMakeLists.txt
'';
```
inspired by [this](https://github.com/cemu-project/Cemu/pull/247) pr.
Also, their submodule just points to some commit of the KhronosGroup's Vulkan-Headers, so I don't think they patched anything.
Both attempts compiled, but segfaulted as soon as I tried to select Vulkan.
