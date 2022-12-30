From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fxload:_updated_to_newer_version_from_libusb1?= =?utf-8?q?=E2=80=99s_examples?=
Date: Fri, 30 Dec 2022 18:19:17 +0000
Message-ID: <208253.rc1059484969@nixpkgs.nixlore.dev>
In-Reply-To: <208253.rc1059108321@nixpkgs.nixlore.dev>
References: <208253@nixpkgs.nixlore.dev> <208253.rc1059108321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208253#discussion_r1059484969
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fxload/default.nix b/pkgs/os-specific/linux/fxload/default.nix
> @@ -1,37 +1,30 @@
> [...]
> +, libusb1
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "fxload";
> -  version = "2002.04.11";
> +  version = libusb1.version;
> +  libusb = libusb1.override { withExamples = true; };

Ah that's how you meant! Yeah `passthru` is an argument to `stdenv.mkDerivation` that gets merged to the derivation attrset after `mkDerivation` processing (see [`pkgs/stdenv/generic/make-derivation.nix`](https://github.com/NixOS/nixpkgs/blob/171ac46b9f63ec61166307af9f4aff03377f88a6/pkgs/stdenv/generic/make-derivation.nix#L507-L511))

So the "declared function" you're thinking about is probably `stdenv.mkDerivation` and it would pass in:
```
stdenv.mkDerivation {
  [...];
  passthru = {
    libusb = [libusbDerviationWithExamples];
  };
  [...];
}
```
and `[libusbDerivationWithExamples]` would be accessible as `fxload.libusb` elsewhere in nixpkgs

But yeah `mkDerivation` semantics is not really a discussion for here

Feel free to use a `let ... in` statement at the top of the file instead of `passthru` if you'd rather. Or @AndersonTorres can say it's fine as a builder argument too as you originally wrote. I'm really not invested in either way -- it was just a question of whether it should be changed to match style
