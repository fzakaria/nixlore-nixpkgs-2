From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Tue, 26 May 2026 13:26:17 +0000
Message-ID: <205690.c4544445554@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4544445554
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters I noticed several of your PRs related to this matter replace `passAsFile = ["var"]` with `printf "%s" "$var"` in `buildCommand` of different derivations, while enabling `__structuredAttrs`. It will break on some systems in an unexpected places because it switches to relying on passing big values through environment variables instead of files, even though they are already being passed as files in JSON.
I tried to cover some cases in pkgs-lib/formats in https://github.com/NixOS/nixpkgs/pull/524404, but there are still many more places to fix.
