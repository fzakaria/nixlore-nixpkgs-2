From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pantheon: manage user session with systemd
Date: Mon, 04 Oct 2021 08:41:31 +0000
Message-ID: <140429.rc721156003@nixpkgs.nixlore.dev>
In-Reply-To: <140429.patch.a4bca9aaef02@nixpkgs.nixlore.dev>
References: <140429@nixpkgs.nixlore.dev> <140429.patch.a4bca9aaef02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140429#discussion_r721156003
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/gala/default.nix b/pkgs/desktops/pantheon/desktop/gala/default.nix
> @@ -71,12 +73,34 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/elementary/gala/commit/bd362ec0c89bd72c5afca3f8313ee70d7ee25357.patch";
> +      sha256 = "1l8dzyk7yncppg8yzhk7ddpccg3c0j95sar19hckc4wy4c1bn1j0";
> +    })
> +    # Hope this can make WITH_SYSTEMD block functions
> +    # and make libsystemd found by pkg-config
> +    # https://github.com/NixOS/nixpkgs/issues/101817#issuecomment-932956940
> +    ./fix-gala-x11-timeout.patch

The patch has been accepted on upstream, however seems that I cannot change this part to `fetchpatch` as the file rename part is ignored and gala will fail to build because of that.

```nix
(fetchpatch {
  url = "https://github.com/elementary/gala/commit/cc8692ab2766d3fde42ebf8eaadeab3f5b3c45f7.patch";
  sha256 = "0c2nwawfdikqfcas4mffcp7klfl9wxxr3m5b7pxwl6iyycg4mwg2";
})
```

Related issue: https://github.com/NixOS/nixpkgs/issues/32084
