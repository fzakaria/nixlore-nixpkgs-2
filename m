From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber: init at 2020-09-23
Date: Fri, 25 Sep 2020 05:44:04 +0000
Message-ID: <98630.rc494759509@nixpkgs.nixlore.dev>
In-Reply-To: <98630.patch.179360d4196f@nixpkgs.nixlore.dev>
References: <98630@nixpkgs.nixlore.dev> <98630.patch.179360d4196f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98630#discussion_r494759509
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/amber/default.nix b/pkgs/tools/graphics/amber/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  prePatch = ''
> +    cp -r ${glslang}/ third_party/glslang
> +    cp -r ${lodepng}/ third_party/lodepng
> +    cp -r ${shaderc}/ third_party/shaderc
> +    cp -r ${spirv-tools}/ third_party/spirv-tools
> +    cp -r ${spirv-headers}/ third_party/spirv-headers
> +    chmod u+w -R third_party

Interesting that these need to be writable, I'd think that CMake would keep all the build artifacts outside these directories. If they do not need to be writable, you could also symlink the sources.
