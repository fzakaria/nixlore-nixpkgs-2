From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Sun, 02 May 2021 11:35:57 +0000
Message-ID: <121151.c830795355@nixpkgs.nixlore.dev>
In-Reply-To: <121151@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#issuecomment-830795355
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are still using vendored OpenSSL.

Patch `deltachat-ffi/Cargo.toml` to remove default `vendored` feature: https://github.com/deltachat/deltachat-core-rust/blob/6971bfc3d4570697fa6b29678e501464cc9deddf/deltachat-ffi/Cargo.toml#L29

This will be fixed in the next version, `CMakeLists.txt` will disable vendoring for OpenSSL and SQLite.
