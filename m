From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck2: init at unstable-2023-05-17
Date: Wed, 17 May 2023 19:12:36 +0000
Message-ID: <232471.r1431383329@nixpkgs.nixlore.dev>
In-Reply-To: <232471@nixpkgs.nixlore.dev>
References: <232471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232471#pullrequestreview-1431383329
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Using rust nightly from external sources is not allowed due to the dependency on import-from-derivation

Instead, you can try adding `RUSTC_BOOTSTRAP = true;`, that can sometimes get around the nightly requirement using stable rust.

Consider using `nix-update-script` for `passthru.updateScript`, it will also handle updating `outputHashes`.

The bugs in `nixpkgs-mozilla` might be fixed in [fenix](https://github.com/nix-community/fenix), so if you wan to package buck2 out of tree, this can be an option.
