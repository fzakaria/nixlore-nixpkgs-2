From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-engines.table-other does not work
Date: Tue, 16 Dec 2025 02:13:29 +0000
Message-ID: <126748.c3658403005@nixpkgs.nixlore.dev>
In-Reply-To: <126748@nixpkgs.nixlore.dev>
References: <126748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126748#issuecomment-3658403005
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any packaging guideline that says that they must be kept as one unit?

I think there is no a such guideline on nixpkgs. It is my own opinion that respects upstream build unit instead of breaking because nixpkgs are packages builders at first, and then distribution.

> Split the package as I suggested above, but put them in their own namespace, and keep the current monolithic package as-is in the top level.

> So Nixpkgs, like other distros, will have to make a choice on whether to override this or not. I think opt-in is the correct behavior, as mentioned, as does Debian, evidently.

Packages in nixpkgs support override to change build configs, why must separation be took? Most of nixpkgs work with overriding or wrapper maker instead of seperated into smaller packages for plugins, optional features and etc, such as tdlib and tdilb e2e only (optional features used in telegram-desktop), fcitx5 addons, fcitx5 rime, password-store (plugins), rofi (plugins, x11 and wayland supports ...) and etc. It is similar to gentoo's USE flag, controlling features by building instead of separated packages.
