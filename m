From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] qt6: 6.4.3 -> 6.5.0
Date: Mon, 10 Apr 2023 08:45:38 +0000
Message-ID: <224469.c1501563926@nixpkgs.nixlore.dev>
In-Reply-To: <224469@nixpkgs.nixlore.dev>
References: <224469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224469#issuecomment-1501563926
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I trouble you to try and pull in [9a4d9eb](https://github.com/NixOS/nixpkgs/commit/9a4d9ebd74a7b5754e470ca1eb97f9677e081b7b) to see if that sorts out zeal-qt6?

Sadly still fails with
```
zeal> CMake Error at src/app/CMakeLists.txt:36 (target_link_libraries):
zeal>   Error evaluating generator expression:
zeal>     $<TARGET_PROPERTY:Qt6::QmlIntegration,_qt_module_has_private_headers>
zeal>   Target "Qt6::QmlIntegration" not found.
```
But the relevant cmake files are indeed in qtdeclarative.

And the whole github contains only a handful of references to `_qt_module_has_private_headers`, have do ideal where did that generator expression came from. Edit: located it in the generated cmake files of qtdeclarative, I think we can assume it's our packaging issue.

Really should take this as a chance to redo our qt packaging.
