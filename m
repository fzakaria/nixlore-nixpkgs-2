From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrain products cannot start -- "The IDE cannot execute a test script in the directory"
Date: Thu, 08 Sep 2022 19:55:15 +0000
Message-ID: <190316.c1241167360@nixpkgs.nixlore.dev>
In-Reply-To: <190316@nixpkgs.nixlore.dev>
References: <190316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190316#issuecomment-1241167360
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the "offending" code, and it doesn't look wrong, but I cannot reproduce this: https://git.jetbrains.org/?p=idea/community.git;a=blob;f=platform/platform-impl/src/com/intellij/idea/StartupUtil.kt;h=621a9ec75b3ff5293be8420ff862f9346b0975dc;hb=HEAD#l795

EDIT: I tried `nix-shell -p jetbrains.rider --pure`, navigate to `~/.cache/JetBrains/Rider2022.2/tmp` and execute the lingering script files.
