From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fuse2fs is missing from the e2fsprogs package.
Date: Tue, 10 Dec 2024 15:46:34 +0000
Message-ID: <163881.c2532111171@nixpkgs.nixlore.dev>
In-Reply-To: <163881@nixpkgs.nixlore.dev>
References: <163881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163881#issuecomment-2532111171
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was still missing for me so i had to do this

```nix
    ((e2fsprogs.override { withFuse = true; }).overrideAttrs (final: prev: {
      postInstall = (prev.postInstall or "") + ''
        cp $fuse2fs/bin/fuse2fs $bin/bin
      '';
    }))
```

withFuse is probably redundant but i left it in just in case
