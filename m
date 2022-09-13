From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Tue, 13 Sep 2022 15:10:42 +0000
Message-ID: <188187.c1245556772@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1245556772
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, they rely on their submodule [here](https://github.com/cemu-project/Cemu/blob/6cf5dc9a569315969aeaec71f058b4fa8bf16993/CMakeLists.txt#L105).
So we either gotta patch this line to do something like find_package+target_link_library or so, or we gotta populate the "dependencies/Vulkan-headers" directory (copying the vulkan-headers from nixpkgs in a postPatch)
