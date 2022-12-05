From: "Shnatsel" <Shnatsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for building auditable rust binaries with cargo-auditable
Date: Mon, 05 Dec 2022 19:06:01 +0000
Message-ID: <200563.c1337988071@nixpkgs.nixlore.dev>
In-Reply-To: <200563@nixpkgs.nixlore.dev>
References: <200563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200563#issuecomment-1337988071
X-GitHub-Login: Shnatsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! `cargo auditable` developer here. I have no experience with Nix, so I would need someone to walk me through the reproduction steps.

If the build doesn't fail but also doesn't inject any audit info, the only reason for that I can think of is the environment variables set by `cargo-auditable` binary are being cleared.

`cargo-auditable` sets the `RUSTC_WORKSPACE_WRAPPER` environment variable so that it gets called in place of `rustc` for packages coming from the current workspace. If this environment variable is not propagated to Cargo, then the callbacks for injecting the audit data are never invoked.

On `strace` the callbacks to inject audit data should show up as `cargo-auditable rustc` followed by a long list of rustc arguments. If there are no such calls, then the `RUSTC_WORKSPACE_WRAPPER` env var almost certainly has been unset.
