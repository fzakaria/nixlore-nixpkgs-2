From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow '-p' option to be customized in fetchpatch
Date: Sat, 01 Apr 2023 22:50:28 +0000
Message-ID: <224259.c1493151455@nixpkgs.nixlore.dev>
In-Reply-To: <224259@nixpkgs.nixlore.dev>
References: <224259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224259#issuecomment-1493151455
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changing the contents of any derivation with a `sha256`/`hash`/etc attr (such as fetchpatch) will not rebuild the derivation if the hash is still cached locally (or on any substituter). it's useful to get into the habit of making the hash part of a derivation invalid (eg flipping the middle letter) every time you change a thing, then you'll get bitten a lot less often.
