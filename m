From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.google_resumable_media: fix tests
Date: Sun, 13 Sep 2020 16:49:57 +0000
Message-ID: <97768.rc487551514@nixpkgs.nixlore.dev>
In-Reply-To: <97768.patch.31a92dc31b5f@nixpkgs.nixlore.dev>
References: <97768@nixpkgs.nixlore.dev> <97768.patch.31a92dc31b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97768#discussion_r487551514
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2454,6 +2454,8 @@ in {
>  
>    google-compute-engine = callPackage ../tools/virtualization/google-compute-engine { };
>  
> +  google-crc32c = callPackage ../development/python-modules/google-crc32c { };

```suggestion
  google-crc32c = callPackage ../development/python-modules/google-crc32c {
    inherit (pkgs) crc32c;
  };
```
