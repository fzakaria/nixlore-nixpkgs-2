From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 2.0.10 -> 2.0.11
Date: Wed, 04 Aug 2021 22:58:33 +0000
Message-ID: <132700.c893027964@nixpkgs.nixlore.dev>
In-Reply-To: <132700@nixpkgs.nixlore.dev>
References: <132700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132700#issuecomment-893027964
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure enough

```
 patches = [
    (fetchpatch {
      name = "revert-cmake-shared-to-module.patch";
      url = "https://github.com/eclipse/mosquitto/commit/e21eaeca37196439b3e89bb8fd2eb1903ef94845.patch";
      sha256 = "14syi2c1rks8sl2aw09my276w45yq1iasvzkqcrqwy4drdqrf069";
      revert = true;
    })
  ];
```

fixes the macos situation. But surely it would be too cheeky to apply such a trick...

(Edit: though I probably would, and open an issue upstream...)
