From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Sat, 29 Oct 2022 11:03:59 +0000
Message-ID: <197185.rc1008681545@nixpkgs.nixlore.dev>
In-Reply-To: <197185@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#discussion_r1008681545
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/default.nix b/pkgs/applications/editors/oni2/default.nix
> @@ -11,6 +11,6 @@ in mkOni2 rec {
>    version = "0.5.7";
>    rev = "v${version}";
>    sha256 = "NlN0Ntdwtx5XLjd1ltUzv/bjmJQR5eyRqtmicppP6YU=";
> -  fetchDepsSha256 = "k7G6jPJfxCCSuSucPfiXljCVJhmjl/BxWMCEjv2tfhA=";
> +  fetchDepsSha256 = "jtPRgAFyoy2ILPQyHVVIzX2DZj30K6xnJei1P4SMtBc=";

Weird, it does not seem to use yarn2nix.

And it seems to fail for me:

```
error: hash mismatch in fixed-output derivation '/nix/store/zwfppn42k5i6f2cvbv23ydlfg0wz86z0-oni2-fetch-deps.drv':
         specified: sha256-jtPRgAFyoy2ILPQyHVVIzX2DZj30K6xnJei1P4SMtBc=
            got:    sha256-k7G6jPJfxCCSuSucPfiXljCVJhmjl/BxWMCEjv2tfhA=
```

Could you perhaps try comparing the two outputs with `diffoscope /nix/store/fkyri627k46clh3mqy9vq9qxbnprzsdx-oni2-fetch-deps /nix/store/dvzk5xy24jvqpkmaibw9zfp89yh7xqlc-oni2-fetch-deps`?
