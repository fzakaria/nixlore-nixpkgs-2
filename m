From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: 1.39.1 -> 1.40.0
Date: Sat, 11 Sep 2021 21:53:33 +0000
Message-ID: <137055.c917486032@nixpkgs.nixlore.dev>
In-Reply-To: <137055@nixpkgs.nixlore.dev>
References: <137055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137055#issuecomment-917486032
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update has broken `libtensorflow` and `sysdig` (and their dependents: https://hydra.nixos.org/eval/1702650#tabs-now-fail); the apparent cause is that grpc now generates code that has to be linked to `libabsl_synchronization`, but users of the generated code do not link to it.
