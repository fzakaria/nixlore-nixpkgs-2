From: "maxdeviant" <maxdeviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Tue, 12 Jul 2022 02:34:25 +0000
Message-ID: <179323.c1181245951@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1181245951
X-GitHub-Login: maxdeviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past it looks like we've referred to Flatpak for how they download the launcher: https://github.com/NixOS/nixpkgs/pull/107046.

I was looking at Flatpak again and in https://github.com/flathub/com.mojang.Minecraft/pull/126 they switch to a different version train (?) of the launcher.

I'm not totally sure what launcher this is, but it coincides with the `launcher-bootstrap` entry in the launcher metadata:

```
curl -s 'https://launchermeta.mojang.com/v1/products/launcher/6f083b80d5e6fabbc4236f81d0d8f8a350c665a9/linux.json' | jq
```

```json
{
  "jre-x64": [],
  "jre-x86": [],
  "launcher-bootstrap": [
    {
      "availability": {
        "group": 2631,
        "progress": 100
      },
      "manifest": {
        "sha1": "b233e56e61f74c8aa69e377fb348dc4643da8b36",
        "size": 460,
        "url": "https://launchermeta.mojang.com/v1/packages/b233e56e61f74c8aa69e377fb348dc4643da8b36/manifest.json"
      },
      "version": {
        "name": "1.0.1221",
        "released": "2022-03-23T23:03:04+00:00"
      }
    }
  ],
```

I'm able to actually download an archive by updating `default.nix` with the following:

```
version = "1.0.1221";

src = fetchurl {
  url = "https://launcher.mojang.com/download/linux/x86_64/minecraft-launcher_${version}.tar.gz";
  sha256 = "cd9f0b44fc9cec42829cb2e71145ee599f3d34c7715b55963514d0a8d36214ab";
};
```

However, once I do so I'm running into issues with `patchelf`, specifically:

```
patchelf: getting info about '/nix/store/xy45mmi9kkvhaqfgip9x0dsffbqz2mvk-minecraft-launcher-1.0.1221/opt/minecraft-launcher/libcef.so': No such file or directory
```
