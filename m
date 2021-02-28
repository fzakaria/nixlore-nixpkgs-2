From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 7.5.0 -> 7.5.1
Date: Sun, 28 Feb 2021 01:12:31 +0000
Message-ID: <112613.c787214434@nixpkgs.nixlore.dev>
In-Reply-To: <112613@nixpkgs.nixlore.dev>
References: <112613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112613#issuecomment-787214434
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with overlay, works fine.

```nix
{ gitkraken, fetchzip }:
gitkraken.overrideAttrs (oldAttrs: rec {
  version = "7.5.1";

  src = fetchzip {
    url = "https://release.axocdn.com/linux/GitKraken-v${version}.tar.gz";
    sha256 = "sha256-7baWXv+SV1LX5p+eH6egp4QfTm1SXK8ITcOEj8yFAXg=";
  };
})
```
