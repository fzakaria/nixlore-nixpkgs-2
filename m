From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive-unstable: 2020-02-15 -> 2022-05-19
Date: Fri, 21 Oct 2022 23:05:58 +0000
Message-ID: <196828.c1287521789@nixpkgs.nixlore.dev>
In-Reply-To: <196828@nixpkgs.nixlore.dev>
References: <196828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196828#issuecomment-1287521789
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No I don't think darwin is broken. It probably works on darwin-aarch64 because we use a newer macos sdk on that architecture, and we shouldn't take this package away from darwin-aarch64 users it works for.

There is a mechanism that can be used to force the new sdk on both architectures, but applying it involves using a special `callPackage` in the same way libfive already uses `libsForQt5.callPackage` so I'm not sure they can be used together. Might get some time to look at this tomorrow, but otherwise it's better to have this broken on one darwin platform than not available on either.
