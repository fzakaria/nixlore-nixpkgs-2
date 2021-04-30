From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-keyboard: 2019-08-26 -> v3.0.5
Date: Fri, 30 Apr 2021 20:12:22 +0000
Message-ID: <121266.rc624163910@nixpkgs.nixlore.dev>
In-Reply-To: <121266.patch.52365fe35ab0@nixpkgs.nixlore.dev>
References: <121266@nixpkgs.nixlore.dev> <121266.patch.52365fe35ab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121266#discussion_r624163910
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -1,14 +1,14 @@
> [...]
> +  version = "3.0.5";
>  
>    src = fetchFromGitHub {
>      owner = "tuxedocomputers";
>      repo = "tuxedo-keyboard";
> -    rev = "d65e76e84cfd8169591fc2a0a7c9219fa19da1b5";
> -    sha256 = "1s48qpwybwh5pwqas2d1v2a7x4r97sm4hr9i4902r1d7h384bv17";
> +    rev = "${version}";

AFAIU this should be `v${version}`. FWIW it's currently failing to download the tarball for me:

```
λ ma27 [~/Projects/nixpkgs] at  tuxedo-keyboard-update ✔
→ b linuxPackages.tuxedo-keyboard                                                           [a872c3b0f2b]
source> trying https://github.com/tuxedocomputers/tuxedo-keyboard/archive/3.0.5.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100   138  100   138    0     0    552      0 --:--:-- --:--:-- --:--:--   552
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> error: cannot download source from any mirror
error: builder for '/nix/store/1z88pcvb6vzx0r4xzwfsndls8f7jaxkf-source.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/7gjzybhbrxx2yd73nch13j5rviw0zm4j-tuxedo-keyboard-5.10.32-3.0.5.drv' failed to build

```
