From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/options/showOption: fix quoting of attr-names that are not identifiers
Date: Thu, 06 Oct 2022 10:15:04 +0000
Message-ID: <194035.c1269749102@nixpkgs.nixlore.dev>
In-Reply-To: <194035@nixpkgs.nixlore.dev>
References: <194035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194035#issuecomment-1269749102
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't have been mixing placeholders and unescaped identifiers in the first place.
Instead, we could represent paths like `[ "etc" { placeholder = "<name>"; } "mode" ]`. This makes the code accurate and moves type-specific logic back to the types where it belongs.
