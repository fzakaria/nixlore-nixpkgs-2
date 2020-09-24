From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildGoPackage` don't support multiple major version of a package
Date: Thu, 24 Sep 2020 00:42:09 +0000
Message-ID: <98604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98604
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test case: https://github.com/nix-community/vgo2nix/pull/42#issuecomment-694672184
`vgo2nix` generates something like this:
```
  {
    goPackagePath = "github.com/cespare/xxhash";
    fetch = {
      type = "git";
      url = "https://github.com/cespare/xxhash";
      rev = "v1.1.0";
      sha256 = "1qyzlcdcayavfazvi03izx83fvip8h36kis44zr2sg7xf6sx6l4x";
    };
  }
  {
    goPackagePath = "github.com/cespare/xxhash/v2";
    fetch = {
      type = "git";
      url = "https://github.com/cespare/xxhash";
      rev = "v2.1.1";
      sha256 = "0rl5rs8546zj1vzggv38w93wx0b5dvav7yy5hzxa8kw7iikv1cgr";
    };
  }
```

In the [shell hook](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-packages/generic/default.nix#L238), it tries to create symbolic link into `GOPATH`, the v2 version will cause error like this:
```
ln: failed to create symbolic link '/var/folders/4p/d9t4y4tn1xzdw_bdjbbdv_m40000gq/T/tmp.eYNogYmXpS-test-mod-0.0.1/src/github.com/cespare/xxhash/v2': Permission denied
```

The solution might be support something like this:
```
  {
    goPackagePath = "github.com/cespare/xxhash";
    fetch = {
      type = "git";
      url = "https://github.com/cespare/xxhash";
      rev = "v1.1.0";
      sha256 = "1qyzlcdcayavfazvi03izx83fvip8h36kis44zr2sg7xf6sx6l4x";
    };
    otherMajorVersions = {
      v2 = {
        type = "git";
        url = "https://github.com/cespare/xxhash";
        rev = "v2.1.1";
        sha256 = "0rl5rs8546zj1vzggv38w93wx0b5dvav7yy5hzxa8kw7iikv1cgr";
      };
    };
  }
```

In the [`configurePhrase`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-packages/generic/default.nix#L116), it's using `unpackFile`, so no issue with `nix-build`, except `unpackFile` is quite slow.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98604
