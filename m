From: "Shnatsel" <Shnatsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for building auditable rust binaries with cargo-auditable
Date: Mon, 05 Dec 2022 20:47:13 +0000
Message-ID: <200563.c1338142198@nixpkgs.nixlore.dev>
In-Reply-To: <200563@nixpkgs.nixlore.dev>
References: <200563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200563#issuecomment-1338142198
X-GitHub-Login: Shnatsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An even easier way to check if cleared env vars are to blame: you can set the `rustc-workspace-wrapper` parameter in [the Cargo config file](https://doc.rust-lang.org/cargo/reference/config.html). 

If the build starts crashing because it can't find additional environment variables, then the environment variables were indeed cleared. If it starts working and the audit data gets embedded, then apparently only `RUSTC_WORKSPACE_WRAPPER` was unset.
