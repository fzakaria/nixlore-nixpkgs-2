From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium headless / chromedriver (Selenium) does not work inside nix sandbox
Date: Mon, 30 Aug 2021 19:45:23 +0000
Message-ID: <136207.c908637738@nixpkgs.nixlore.dev>
In-Reply-To: <136207@nixpkgs.nixlore.dev>
References: <136207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136207#issuecomment-908637738
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully used the chrome from nixpkgs in docker containers made with dockerTools recently. I had to take the following two things into account to make it work. I'm not sure how well this will transfer to build sandboxes but it should be similar.

Chrome/chromium will crash if you don't specify `FONTCONFIG_FILE`. Even setting an an empty fontconfig avoids it. See here https://discourse.nixos.org/t/chromedriver-chromium-headless-in-a-docker-container-what-am-i-missing/5439
```
let
  pkgs = import <nixpkgs> {};
in
  pkgs.runCommand "chromium-headless-invocation" {} ''
    export FONTCONFIG_FILE=${pkgs.makeFontsConf { fontDirectories = [];}}
    ${pkgs.chromium}/bin/chromium-browser --headless --no-sandbox --disable-gpu --screenshot "https://github.com"
  ''
```
Another thing, iirc, is that recent chrome uses p11-kit via nss for ssl certs, which means you need to have ssl certs in `/etc/ssl/certs/ca-certificates.crt` . https://github.com/NixOS/nixpkgs/blob/7c38b03f742a657bf38e9579adeb608fc7cc5f1a/pkgs/development/libraries/p11-kit/default.nix#L34

Hope that helps
