From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Mon, 07 Mar 2022 21:06:14 +0000
Message-ID: <161570.c1061136036@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1061136036
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/commit/87651b32fe44b9cdeb5dc55d6197d5c5158ce42a this was originally `buildInputs` and https://github.com/NixOS/nixpkgs/commit/a1a5ea59433257ab3a46bb67aaf05e9b7d8aa071 made it for `nativeBuildInputs` as @FRidh mentions.

TBH this is why I just don't really like `checkInput` as a concept. It is just too unclear what it should do. In a way, the best thing is to make it *only* `buildInputs`, and then extend `PATH` and other stuff to include those too as if they were `nativeBuidInputs`.
