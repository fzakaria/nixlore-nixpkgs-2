From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to fetch Rust/Cargo dependencies through TLS-intercepting proxy
Date: Thu, 28 Oct 2021 16:00:59 +0000
Message-ID: <89526.c953985118@nixpkgs.nixlore.dev>
In-Reply-To: <89526@nixpkgs.nixlore.dev>
References: <89526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89526#issuecomment-953985118
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I am understanding this issue correctly, it seems like `buildRustPackage` needs to allow consumers to disable the TLS chain overriding that happens here:
https://github.com/NixOS/nixpkgs/blob/419513cf2df1baf736a04e46306a162060b8dd31/pkgs/development/compilers/rust/cargo.nix#L34-L42
