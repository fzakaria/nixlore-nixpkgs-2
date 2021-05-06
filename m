From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rq: fix compilation by disabling '-Werror'
Date: Thu, 06 May 2021 18:09:18 +0000
Message-ID: <121536.r653751247@nixpkgs.nixlore.dev>
In-Reply-To: <121536@nixpkgs.nixlore.dev>
References: <121536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121536#pullrequestreview-653751247
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch looks correct, but I wonder if we should take a more general approach by removing `#[deny(warnings)]` like they did [here](https://github.com/NixOS/nixpkgs/pull/98324/files).

In general, any Rust stable version bump could cause any `deny(warnings)` package to break despite not having any real problems, so I'm tempted to patch out the `deny(warnings)` permanently rather than anything else temporarily.
