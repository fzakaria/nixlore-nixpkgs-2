From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: fix libindicator and screenshare, add wayland support
Date: Thu, 03 Dec 2026 04:25:13 +0000
Message-ID: <246852.c7367622220@nixpkgs.nixlore.dev>
In-Reply-To: <246852@nixpkgs.nixlore.dev>
References: <246852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246852#issuecomment-7367622220
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `app.asar` calls `components.whenReady()`, which only exists in the Castlabs Electron that rambox bundles (master's 3.2.0 AppImage ships `45.2.1+wvcus`), so running it on nixpkgs `electron` throws the `whenReady` TypeError at startup (reproduced at this head under Xvfb); the bundled Electron needs to stay.
