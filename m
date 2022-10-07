From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.bip_utils: 2.2.1 -> 2.7.0
Date: Fri, 07 Oct 2022 20:43:40 +0000
Message-ID: <194954.c1272072353@nixpkgs.nixlore.dev>
In-Reply-To: <194954@nixpkgs.nixlore.dev>
References: <194954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194954#issuecomment-1272072353
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package `sr25519-bindings` does not build on darwin because of missing iconv.

Please add libiconv conditionally to buildInputs : `buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];`
