From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Thu, 10 Nov 2022 16:31:46 +0000
Message-ID: <200470.c1310565221@nixpkgs.nixlore.dev>
In-Reply-To: <200470@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#issuecomment-1310565221
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think of [4e730bb](https://github.com/NixOS/nixpkgs/commit/4e730bbe4d567bbb65cc946fdbbadab0f4d99546), as opposed to having a separate `npmPruneFlags`? Or do you think I should adjust the diagnostic to suggest `npmFlags = [ "--legacy-peer-deps" ]`?

I assume `--legacy-peer-deps` would affect any subcommand that regenerates the package tree, so it might make sense as a general `npmFlags` option rather than only for `ci` and `prune`

But I also still think it would probably be good to otherwise keep both `npmFlags` and `npmInstallFlags` on the `npm prune` command (like you have in 4e730bb) to avoid unexpected differences in behavior when using a flag that should only matter for install-related stuff but still affects prune (e.g. adding another `--omit` to `npmInstallFlags`)

How do you feel about that? Keeping the change in 4e730bb but also adjusting the diagnostic to suggest `npmFlags = [ "--legacy-peer-deps" ]`
