From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: 0.118 -> 0.119
Date: Sun, 13 Jun 2021 05:57:38 +0000
Message-ID: <126688.c860158444@nixpkgs.nixlore.dev>
In-Reply-To: <126688@nixpkgs.nixlore.dev>
References: <126688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126688#issuecomment-860158444
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.119 tarball release lacks the subprojects wrap files needed to be able to run tests currently.

https://gitlab.freedesktop.org/polkit/polkit/-/tree/master/subprojects

```
test/meson.build:13:0: ERROR: Neither a subproject directory nor a mocklibc.wrap file was found.
```

The above error will be produced trying to use `meson` to configure testing of `polkit` without patching in this subprojects directory. I am wondering if we want to patch this in or does this warrant waiting on using `meson` for building `polkit`?
