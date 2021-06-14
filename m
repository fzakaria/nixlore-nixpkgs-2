From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-testing: update to latest 5.13-rc6
Date: Mon, 14 Jun 2021 11:24:50 +0000
Message-ID: <125082.c860609208@nixpkgs.nixlore.dev>
In-Reply-To: <125082@nixpkgs.nixlore.dev>
References: <125082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125082#issuecomment-860609208
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh found the reason for the changes to `common-config.nix`: 
removal of `/dev/kmem`:
    - https://cateee.net/lkddb/web-lkddb/DEVKMEM.html
    - https://github.com/torvalds/linux/commit/bbcd53c960713507ae764bf81970651b5577b95a
removal of `gma600`:
    - https://cateee.net/lkddb/web-lkddb/DRM_GMA600.html
removal of `module_compress`:
    - https://cateee.net/lkddb/web-lkddb/MODULE_COMPRESS.html
    - might want to enable one of these instead:
        - https://cateee.net/lkddb/web-lkddb/MODULE_COMPRESS_XZ.html - current default in nixpkgs
        - https://cateee.net/lkddb/web-lkddb/MODULE_COMPRESS_GZIP.html
        - https://cateee.net/lkddb/web-lkddb/MODULE_COMPRESS_NONE.html - maybe nice, since initrd is usualy compressed anyways
        - https://cateee.net/lkddb/web-lkddb/MODULE_COMPRESS_ZSTD.html - probably a good alternative

I'll test and push an updated branch after building is complete
