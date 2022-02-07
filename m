From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wireplumber:_0.4.7_=E2=86=92_0.4.8?=
Date: Mon, 07 Feb 2022 19:25:41 +0000
Message-ID: <158494.c1031833906@nixpkgs.nixlore.dev>
In-Reply-To: <158494@nixpkgs.nixlore.dev>
References: <158494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158494#issuecomment-1031833906
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went ahead and updated, ran into...
- `route-settings-api` removal broke my config and wp refused to start
-  `restore-stream` changes resulted in
  `[string "restore-stream.lua"]:13: attempt to index a nil value (field 'properties') stack traceback: [string "restore-stream.lua"]:13: in local 'chunk' [string "sandbox.lua"]:95: in function 'sandbox'`
  this looks like a bug introduced by [5028737032157d574e21f86dc5e1aaaa5a43f6f9](https://gitlab.freedesktop.org/pipewire/wireplumber/-/commit/5028737032157d574e21f86dc5e1aaaa5a43f6f9), which doesn't properly handle missing config items where previously it was supposed to fall back to defaults.

[updates to my config](https://github.com/arcnmx/nixexprs/commit/fd091abad001f2bca857ae24190a577d60481432) allowed me to proceed, and it's working normally at a glance. Will continue to use it from now on and see if anything else comes up.
