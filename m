From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.wrapQtAppsHook: also wrap scripts, pretty error, show hints
Date: Thu, 14 Jul 2022 11:35:21 +0000
Message-ID: <181465.c1184339158@nixpkgs.nixlore.dev>
In-Reply-To: <181465@nixpkgs.nixlore.dev>
References: <181465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181465#issuecomment-1184339158
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't `buildInputs` be more appropriate as qtbase is a runtime dependencies?

only `nativeBuildInputs` are passed to `qtHostPathHook`
[the manual](https://gsc.io/70266391-48a6-49be-ab5d-acb5d7f17e76-nixpkgs/doc/nixpkgs-manual/html/ssec-setup-hooks.html) says that also `buildInputs` should be passed ...

probably must be in both `buildInputs` and `nativeBuildInputs`

> `qtWrapperArgs` is set by `wrapQtAppsHook` itself, checking it again sounds unreasonable.

`qtHostPathHook` is called for every item in `nativeBuildInputs`

the first check can be "tricked" by `buildInputs = [ qtbase ]` which will set `qtPluginPrefix`
