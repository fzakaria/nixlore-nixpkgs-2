From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheldon: init at 0.6.6
Date: Sun, 12 Jun 2022 03:04:03 +0000
Message-ID: <177024.c1153056369@nixpkgs.nixlore.dev>
In-Reply-To: <177024@nixpkgs.nixlore.dev>
References: <177024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177024#issuecomment-1153056369
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested on my local and it's failing at the libgit2-sys compilation step, it's actually missing the `Security` framework for darwin. Do you know how to bring that ?
- in `all-packages.nix` you have to add a line like `    inherit (darwin.apple_sdk.frameworks) Security;` (just copy and paste one of the other examples.
- you can now pass the `Security` arguments inside your derivation and add it to 
`buildInputs = lib.optional stdenv.isDarwin [ Security ];`

let me know if anything doesn't make sense. Happy to elaborate and test again.
