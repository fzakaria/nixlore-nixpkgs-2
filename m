From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect use of -frandom-seed
Date: Mon, 19 Jun 2023 15:15:15 +0000
Message-ID: <153793.c1597365996@nixpkgs.nixlore.dev>
In-Reply-To: <153793@nixpkgs.nixlore.dev>
References: <153793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153793#issuecomment-1597365996
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also problematic for content-addressed builds. The presence of frandom-seed causes object files to change (substantially) according to the derivation hash, giving a new content-addressed output in cases where the derivation's output might otherwise have been identical.

/cc @thufschmitt @Ericson2314 who may be interested on the content-addressed side and also compiler side.

AFAIU, if setting `-frandom-seed`, it should be set to something like the hash of the path of the object file being built so that it is unique to the object file rather than the project being built. Perhaps this should be handled in the compiler wrapper?
