From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/libinput: change mouse device defaults
Date: Tue, 09 Feb 2021 12:20:05 +0000
Message-ID: <110350.c775897796@nixpkgs.nixlore.dev>
In-Reply-To: <110350@nixpkgs.nixlore.dev>
References: <110350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110350#issuecomment-775897796
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find the `mkDefaultForDevice` approach a little awkward. Maybe prefer only defining the relevant options for the given type, i.e. remove `scrollMethod`, `tapping`, and `tappingDragLock` from `mkConfigForDevice` and add them only to the touchpad further down:

```
mouse = mkConfigForDevice "mouse";
touchpad = (mkConfigForDevice "touchpad") // {
  scrollMethod = mkOption {…};
  tapping = mkOption {…};
  tappingDragLock = mkOption {…};
};
```
