From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia support in both docker and podman seems to be broken
Date: Fri, 14 Jan 2022 08:51:20 +0000
Message-ID: <136920.c1012924853@nixpkgs.nixlore.dev>
In-Reply-To: <136920@nixpkgs.nixlore.dev>
References: <136920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136920#issuecomment-1012924853
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this be related to the `etc/nvidia-container-runtime/config.toml` in the `nvidia-docker` packages? In it, the following line makes me wonder if the `@` is correct:
```
ldconfig = "@/nix/store/4687f3vcym7a3ipjh0lfm5qlr12m76nr-glibc-2.33-59-bin/bin/ldconfig"
```

Edit:
the real culprit seems to be `nvidia-container-cli`, e. g. `sudo nvidia-container-cli list` yields the same error `nvidia-container-cli: initialization error: driver error: failed to process request`.

Edit 2:
Since the failure seems to originate from the `nvidia-container-cli` binary, which originates fro the `libnvidia-container` packages, let's pull in the maintainer: @cpcloud
