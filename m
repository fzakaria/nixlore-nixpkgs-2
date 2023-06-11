From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-ndi does not build
Date: Sun, 11 Jun 2023 20:09:13 +0000
Message-ID: <219578.c1586322972@nixpkgs.nixlore.dev>
In-Reply-To: <219578@nixpkgs.nixlore.dev>
References: <219578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219578#issuecomment-1586322972
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that there seems to be a bug in the current ndi derivation that requires a workaround to actually be able to supply a custom version at the moment, as tested locally by me.

The current `unpackPhase` uses the `src` of the derivation, rather than using the `$src` environment variable present in the stdenv.
The result is a derivation that *always* depends on the version of the file that is used in the upstream *nixpkgs* definition.

https://github.com/NixOS/nixpkgs/blob/4dc1df8ad3427b7853e49261adaa15ecd65baa03/pkgs/development/libraries/ndi/default.nix#L31

I'm copy&pasting the following from my `nix repl` to make sure everything is 100% accurate, sorry for the dense one-liners.

So when updating to the new version like this in a local shell (or in any nix expression), one should be able to override like this¹:

```nix
pkgs.ndi.overrideAttrs (self: super: { version = "5.5.4"; src = pkgs.requireFile rec { name = "${self.installerName}.tar.gz"; sha256 = "sha256:c16db57b467d06cce1455393df744f152623b48ae53d76aa6ac4b3b5f0e3bde8"; message = "update the file again please"; }; })
```

This however fails building (prefix with `:b` in `nix repl`):

```text
error: builder for '/nix/store/06024yxsdxpdd4gy18b022yfgjzqi9ki-Install_NDI_SDK_v5_Linux.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       >
       >   https://ndi.tv/sdk/
       >
       > Once you have downloaded the file, please use the following command and
       > re-run the installation:
       >
       >   $ nix-prefetch-url file://$PWD/Install_NDI_SDK_v5_Linux.tar.gz
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/06024yxsdxpdd4gy18b022yfgjzqi9ki-Install_NDI_SDK_v5_Linux.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/cl1qmjyfndmcngmkir0cj7xmxaxn2jwp-ndi-5.5.4.drv' failed to build
```

The reason this contains the upstream error message and not the one provided in the repl is precisely because the `${src}` in the above piece of code is evaluated in nix, not the stdenv shell so it cannot be overridden.
This is also visible in the derivation for `ndi-5.5.4` which lists both the old and new version of the file as its inputs, as the old one is being interpolated:

```console
% nix show-derivation /nix/store/cl1qmjyfndmcngmkir0cj7xmxaxn2jwp-ndi-5.5.4.drv
[snip]
      "unpackPhase": "unpackFile /nix/store/6rx5a4pxzfdbm6q9si2gpqzpnbfp8c94-Install_NDI_SDK_v5_Linux.tar.gz\necho y | ./Install_NDI_SDK_v5_Linux.sh\nsourceRoot=\"NDI SDK for Linux\";\n",
[snip]
    "inputDrvs": {
      "/nix/store/06024yxsdxpdd4gy18b022yfgjzqi9ki-Install_NDI_SDK_v5_Linux.tar.gz.drv": [
        "out"
      ],
      "/nix/store/4ipmv8hn6hak618qy9fr49m5yazphvcg-Install_NDI_SDK_v5_Linux.tar.gz.drv": [
        "out"
      ],
[snip]
```

(notice the unpackPhase still referencing the old file starting with `6rx[…]` rather than the new `sr2[…]` one listed later¹)

So the temporary workaround is to provide the fixed `unpackPhase` in the `overrideAttrs`:

```nix
pkgs.ndi.overrideAttrs (self: super: { version = "5.5.4"; src = pkgs.requireFile rec { name = "${self.installerName}.tar.gz"; sha256 = "sha256:c16db57b467d06cce1455393df744f152623b48ae53d76aa6ac4b3b5f0e3bde8"; message = self.installerName; }; unpackPhase = "unpackFile \${src}\necho y | ./${self.installerName}.sh\nsourceRoot=\"NDI SDK for Linux\";\n"; })
```

¹: provided the current version was retrieved from upstream by:

1. fetching the file (`Install_NDI_SDK_v5_Linux.tar.gz`)
1. adding it to the store (`nix-store --add-fixed sha256 Install_NDI_SDK_v5_Linux.tar.gz`) yielding `/nix/store/sr2nl8nqbcdl45l28dkjjr8zqky0smfq-Install_NDI_SDK_v5_Linux.tar.gz`
1. hashing that file using `sha256sum` (at time of writing `c16db57b467d06cce1455393df744f152623b48ae53d76aa6ac4b3b5f0e3bde8`)

I will provide a Pull Request for this shortly.
