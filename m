From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.6.5 bootstrap binary installation segfault on musl
Date: Wed, 28 Jul 2021 12:23:31 +0000
Message-ID: <118731.c888265595@nixpkgs.nixlore.dev>
In-Reply-To: <118731@nixpkgs.nixlore.dev>
References: <118731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118731#issuecomment-888265595
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is known, but unrelated to our GHC derivation, see <https://github.com/NixOS/nixpkgs/issues/131557>. It fails while building `python3`, not GHC.

One workaround could be to build with an overlay like this for now:
```
self: super: {
  python3 = super.python3.override { enableLTO = false; };
}
```
