From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.wrapQtAppsHook: also wrap scripts, pretty error, show hints
Date: Thu, 14 Jul 2022 11:44:07 +0000
Message-ID: <181465.c1184347403@nixpkgs.nixlore.dev>
In-Reply-To: <181465@nixpkgs.nixlore.dev>
References: <181465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181465#issuecomment-1184347403
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~`qtHostPathHook` is at `hostOffset`, if I understood correctly it's call for dependencies in the same offset as `qtbase` itself, as the wrapper has to reflect runtime dependencies in `buildInputs`, `qtbase` also should be in `buildInputs`, I insist.~~
I think the correct fix is to move `qtHostPathHook` from `hostOffset` to `targetOffset`, as in cc-wrappers, `wrapQtAppsHook` is in `nativeBuildInputs`, just like a compiler, and it should look for runtime dependencies of the wrapped binary in `buildInputs`, or in other words, its `targetOffset`.
