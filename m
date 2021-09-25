From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Sat, 25 Sep 2021 12:28:53 +0000
Message-ID: <137512.c927114300@nixpkgs.nixlore.dev>
In-Reply-To: <137512@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-927114300
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azuwis kitty now has commits https://github.com/kovidgoyal/kitty/commit/558fad1630f0ae5f6e464030009cf09e705bb80e and https://github.com/kovidgoyal/kitty/commit/fe0d1034aa07ce6c7acd106870b6a1da064bf6ba, which you can `fetchpatch`  so you don't need to include a patch directly in Nixpkgs.

@SuperSandro2000
> Then we can't merge this PR.

Why not? The old Apple notification API is the only one available on macOS 10.12 but is deprecated on macOS 11. The newer API is not available on macOS 10.12 but is the recommended one on macOS 11. kitty has code in its build system to determine which one to use automatically. The only missing piece to make this all work then is to add `UserNotifications` to the `buildInputs` only when it exists in the SDK. Or do you have a better solution?
