From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Mon, 23 Jan 2023 00:26:19 +0000
Message-ID: <181787.c1399656004@nixpkgs.nixlore.dev>
In-Reply-To: <181787@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#issuecomment-1399656004
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after doing some manual testing, I've learned two things:

- ~`patchShebangs .` doesn't seem to be necessary anymore (at least according to some very cursory tests on m1 mac. Planning to test on x86-64 linux/nixos as well)~ edit: still necessary, I think. Inspecting the output, i see some `#!/user/bin/env python` shebangs in some python binaries (like `watchman-diag`).
- `-DWATCHMAN_STATE_DIR=/run/watchman` results in a broken-by-defualt experience, since `/run` isn't writable by non-root. The `--disable-statedir` option we were using before doesn't seem to work anymore, but it is functionally equivalent to using `/tmp` on NixOS (since that is what watchman ultimately falls back to). It _is_ functionally different on macOS, though, since macOS populates `$TMPDIR` with a private-per-user path on each boot.
  
  I propose `-DWATCHMAN_STATE_DIR=/tmp` as the least-bad option. Watchman deliberately avoids the use of `/tmp` for security concerns on multi-user systems, since another malicious user could make the watchman tmpdir a symlink. But the last version was effectively usign `/tmp` anyways by setting `--disable-statedir` ([here are the seemingly not-up-to-date docs on the matter](https://facebook.github.io/watchman/docs/cli-options.html#quick-note-on-default-locations))  I wish they would just use something under `$HOME` to mitigate that instead of a hardcoded-at-compile-time path :/
