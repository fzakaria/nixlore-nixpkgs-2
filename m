From: "bobajeff" <bobajeff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kate doesn't ask for privileged escalation when editing a file owned by root
Date: Fri, 22 Sep 2023 15:48:45 +0000
Message-ID: <176409.c1731647034@nixpkgs.nixlore.dev>
In-Reply-To: <176409@nixpkgs.nixlore.dev>
References: <176409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176409#issuecomment-1731647034
X-GitHub-Login: bobajeff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this bug is still present.

I suspect nix isn't building ktexteditor with `ENABLE_KAUTH` on. Which enables [KAuth integration](https://phabricator.kde.org/D4847). Could @tteggel or @nyanloutre confirm this?

see: https://github.com/KDE/ktexteditor/blob/master/CMakeLists.txt#L43
