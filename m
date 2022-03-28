From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bin-paste: init at 2.0.0
Date: Mon, 28 Mar 2022 14:58:18 +0000
Message-ID: <165488.c1080761852@nixpkgs.nixlore.dev>
In-Reply-To: <165488@nixpkgs.nixlore.dev>
References: <165488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165488#issuecomment-1080761852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: I've had to revert [the change from `darwin.apple_sdk.frameworks.Security` to `Security`](https://github.com/NixOS/nixpkgs/pull/165488#discussion_r835904230) as it resulted in errors

You need something similar to the following snippet in all-packages.

```
qtwebview = callPackage ../modules/qtwebview.nix {
  inherit (darwin.apple_sdk.frameworks) CoreFoundation WebKit;
};
```

> I've renamed the top-level package in nixpkgs to bin-paste, I've left the NixOS service as services.bin though, please let me know if that's alright.

Please update that one, too.
