From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Mon, 10 Oct 2022 20:59:41 +0000
Message-ID: <184511.c1273814691@nixpkgs.nixlore.dev>
In-Reply-To: <184511@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#issuecomment-1273814691
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the Node version of Playwright something else that the driver bundle we need?

im doing something like this ... (draft, not tested) (i hope there is a simpler way)

```sh
echo "replacing playwright binaries"
pw=$HOME/.cache/ms-playwright
mkdir -p $pw

pw_rev() {
  cat node_modules/playwright-core/browsers.json |
  jq -r '.browsers | .[] | first(select(.name == $s)) | .revision' --arg s "$1"
}

pw_chromium=$pw/chromium-$(pw_rev chromium)
mkdir -p $pw_chromium/chrome-linux
ln -s ${chromium}/bin/chromium $pw_chromium/chrome-linux/chromium

pw_ffmpeg=$pw/ffmpeg-$(pw_rev ffmpeg)
mkdir -p $pw_ffmpeg
ln -s ${ffmpeg}/bin/ffmpeg $pw_ffmpeg/ffmpeg-linux

pw_firefox=$pw/firefox-$(pw_rev firefox)
mkdir -p $pw_firefox/firefox
ln -s ${firefox}/bin/firefox $pw_firefox/firefox/firefox

# todo: webkit
```

... and/or

```sh
PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1 \
ELECTRON_SKIP_BINARY_DOWNLOAD=1 \
yarn install
```
