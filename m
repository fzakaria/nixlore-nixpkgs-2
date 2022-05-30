From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lm4tools: init at 0.1.3
Date: Mon, 30 May 2022 13:36:58 +0000
Message-ID: <175052.c1141170681@nixpkgs.nixlore.dev>
In-Reply-To: <175052@nixpkgs.nixlore.dev>
References: <175052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175052#issuecomment-1141170681
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It also sets `dontAddDisableDepTrack = false;` on every other platform (previous value: `null`).

So we probably want something like this?

```
dontAddDisableDepTrack = lib.optional stdenv.targetPlatform.isWindows true;
```
