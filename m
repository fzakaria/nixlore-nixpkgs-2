From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fxload:_updated_to_newer_version_from_libusb1?= =?utf-8?q?=E2=80=99s_examples?=
Date: Thu, 19 Jan 2023 12:14:54 +0000
Message-ID: <208253.c1396886681@nixpkgs.nixlore.dev>
In-Reply-To: <208253@nixpkgs.nixlore.dev>
References: <208253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208253#issuecomment-1396886681
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you verify the fxload version? it should be 1.0.26

The version seems to be 1.0.26, but the self-reported version (i.e. `fxload -V`) seems to come from the date it was built by default (which is set to unix epoch in nix build environment): https://github.com/libusb/libusb/blob/e263e32f20b903ed1d2c68fe3d80b55d7cfae52e/examples/fxload.c#L45

Perhaps the libusb derivation could add a `"-DFXLOAD_VERSION=${version}"` to cppflags if `withExamples` is enabled, but it's cosmetic anyway so I'm not sure it matters much
