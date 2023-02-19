From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build environment variables size reaching ARG_MAX limit on musl
Date: Sun, 19 Feb 2023 03:49:51 +0000
Message-ID: <217075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217075
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seen with tdesktop, and recently libreoffice-fresh, on x86_64-unknown-linux-musl.

musl has 128K ARG_MAX limit, darwin has 256K.
Once these limits are reached (can check with `printenv | wc -c`), all `find ... -exec` will fail.

We are the only distro running into this, because our nix store path names (in PATH, etc.) bloat the environment variables size quite a bit.

After some discussions in musl irc, for musl-linux it would be possible to patch findutils to ignore the limit, since the kernel actually has a significantly higher limit (which is dynamically calculated relatively to the process stack size).

But even if we can use this workaround for musl, we might eventually run into this on darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217075
