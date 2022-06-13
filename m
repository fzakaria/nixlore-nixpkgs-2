From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchlog: init at 1.152.0
Date: Mon, 13 Jun 2022 19:28:11 +0000
Message-ID: <177543.c1154345665@nixpkgs.nixlore.dev>
In-Reply-To: <177543@nixpkgs.nixlore.dev>
References: <177543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177543#issuecomment-1154345665
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably unrelated to this program specifically. But the crates index can be very slow to pull.

Maybe we should consider sharing the index. For example all `buildRustPackage` derivations could use the same index fetch. It would just need to be updated when a package wants to use a version that isn't yet in the shared index. It is one more hash to update but it should be manageable. Or maybe we can use that new dynamic derivation support to have it update mostly on its own.
