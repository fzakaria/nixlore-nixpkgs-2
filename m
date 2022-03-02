From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: add Apple Intel support
Date: Wed, 02 Mar 2022 17:35:49 +0000
Message-ID: <160531.c1057195662@nixpkgs.nixlore.dev>
In-Reply-To: <160531@nixpkgs.nixlore.dev>
References: <160531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160531#issuecomment-1057195662
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried but that is often not possible because if the app has entitlements then it needs to be signed. I encountered this recently with iTerm2 (https://github.com/NixOS/nixpkgs/pull/160417).

Keybase has 2 entitlements (`codesign -d --entitlements - ~/.nix-profile/Applications/Keybase.app`):
1. `com.apple.security.cs.allow-jit`
2. `com.apple.security.cs.allow-unsigned-executable-memory`

Presumably that means that it would need to be signed also.
