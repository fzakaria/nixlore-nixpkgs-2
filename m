From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 13.0.1 -> 14.0.0
Date: Sun, 02 Apr 2023 20:56:14 +0000
Message-ID: <224264.c1493438043@nixpkgs.nixlore.dev>
In-Reply-To: <224264@nixpkgs.nixlore.dev>
References: <224264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224264#issuecomment-1493438043
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The different hash is the cargoHash, could it be that the dependencies are different on darwin and on linux ?

Cargo should always vendor all dependencies on all platforms, so I don't think that would be causing the issue. I looked through the changes to `Cargo.lock` on diff.rs and couldn't find any suspicious changes. Might be useful to do a diffoscope of the unpacked `cargoDeps` on different platforms.

> @figsoda I'm not sure what he is talking about, I'm running atuin on darwin and don't have a problem. I'm on x86_64.

I think we have to ignore it for now until we get a response to https://github.com/NixOS/nixpkgs/pull/219412#issuecomment-1493290938, since none of us can reproduce it.

> this release adds support for nushell, should we add it to the gen-completions script ?

Adding it to `installShellCompletion` would cause a mass rebuild. It would be nice to if anyone knows how/where to install nushell completions, but I'm fine either way.
