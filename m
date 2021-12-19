From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: Fix some things for cross builds
Date: Sun, 19 Dec 2021 22:02:38 +0000
Message-ID: <138321.c997469195@nixpkgs.nixlore.dev>
In-Reply-To: <138321@nixpkgs.nixlore.dev>
References: <138321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138321#issuecomment-997469195
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the opposite situation in e.g. https://github.com/obsidiansystems/ledger-app-rust-example/, i.e. failing to build unless I removed it, so it seems a bit contextual, what linker is better when.

As far as I can tell, by default, it uses LLD, which is multi-target like most LLVM tools. I thought that was a fine default, and it's better to be consistent than make a cross special case. I am quite surprised to see it trying to use plain `cc` in your example.
