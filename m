From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: substituteStream: deprecate `--replace` in favor of `--replace-{fail,warn,quiet}`
Date: Tue, 31 Oct 2023 14:25:00 +0000
Message-ID: <260776.c1787324747@nixpkgs.nixlore.dev>
In-Reply-To: <260776@nixpkgs.nixlore.dev>
References: <260776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260776#issuecomment-1787324747
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are cases where wide patching is done, kinda like `substituteInPlace **/*.sh --replace '/bin/sh' "${bash}/bin/sh"`. This will raise a lot of warnings, and these are expected. A `--replace-quiet` would clearly declare the patching strategy, and with `--replace-quiet` available the printed warnings of non-replacements will become a lot more actionable.
