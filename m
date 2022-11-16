From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: build with meson
Date: Wed, 16 Nov 2022 09:40:23 +0000
Message-ID: <201379.c1316693435@nixpkgs.nixlore.dev>
In-Reply-To: <201379@nixpkgs.nixlore.dev>
References: <201379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201379#issuecomment-1316693435
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mpv-player/mpv/blob/75d938912ddd50f5658d874c59e1b50e13b28bf1/TOOLS/macos-sdk-version.py is used to fetch the SDK location and version which uses `xcrun` internally or takes it from (seemingly?) non-standard env vars: `MACOS_SDK` and `MACOS_SDK_VERSION`.

When you add `xcrun`, MPV successfully compiles and links but then fails with

```
python3: can't open file '/private/tmp/nix-build-mpv-0.35.0.drv-2/source/build/TOOLS/osxbundle.py': [Errno 2] No such file or directory
```

The file isn't there; `TOOLS` is in `source`, not `source/build`.
