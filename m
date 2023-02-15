From: "kwbauson" <kwbauson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: allow adding custom runner name suffix
Date: Wed, 15 Feb 2023 15:08:20 +0000
Message-ID: <210576.c1431519039@nixpkgs.nixlore.dev>
In-Reply-To: <210576@nixpkgs.nixlore.dev>
References: <210576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210576#issuecomment-1431519039
X-GitHub-Login: kwbauson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm a huge fan of this module and its configurability! Also very glad about the systemd hardening, makes me feel a lot more confident using it!

The reason for my suggested change is that:
- as-is, the name is hard-coded at `nix` build time, but for my use-case I need unique dynamic names at runtime
- the `name` that's set is a few levels deep in the service config and passed to the configure script within a `let` block which isn't quite overrideable enough, so I'd have to copy out most of the logic to configure the runner to override `ExecStartPre`
