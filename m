From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtwebkit: Mark known vulnerable
Date: Sat, 19 Nov 2022 18:59:42 +0000
Message-ID: <201028.c1320947461@nixpkgs.nixlore.dev>
In-Reply-To: <201028@nixpkgs.nixlore.dev>
References: <201028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201028#issuecomment-1320947461
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like kmymoney is affected by this because it takes `kdewebkit` as an input.  What should it be using instead?  [Upstream's dependency list](https://invent.kde.org/office/kmymoney/-/wikis/Build-environment) does not specify any specific web engine, but [`CMakeLists.txt`](https://invent.kde.org/office/kmymoney/-/blob/e2c4fa770527708ed5525daffd0ac76ab94afb99/CMakeLists.txt#L113) tries to find `WebEngineWidgets` and `WebKitWidgets`.
