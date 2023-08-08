From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt: init at 1.2.3
Date: Tue, 08 Aug 2023 15:43:04 +0000
Message-ID: <247714.r1567593004@nixpkgs.nixlore.dev>
In-Reply-To: <247714@nixpkgs.nixlore.dev>
References: <247714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247714#pullrequestreview-1567593004
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lgtm aside from the small nitpick

> I think you should make zig_0_11 the default zig, and override the packages that really have no choice but to use an older zig inside them

sounds like a good idea

> the natural thing to do is to have a global zig0_11Hook that both packages use

I'm still a bit unsure how to expose the hooks, whether it should be within the `zig` package, as a `passthru`s (`zig.hook`, `zig_0_9.setupHook`), a separate attribute (`zigHook`, `zig0_11Hook`, `zigHook0_9`), or be separated into multiple hooks that handle each phase

@AndersonTorres went with a single top-level attribute `zigHook` + overrides in the PR that introduced it, so I would like to hear from them as well
