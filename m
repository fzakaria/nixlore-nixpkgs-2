From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add 'wasm32-unknown' to known targets
Date: Mon, 15 Jun 2020 10:32:57 +0000
Message-ID: <90223.rc440082687@nixpkgs.nixlore.dev>
In-Reply-To: <90223.rc439787826@nixpkgs.nixlore.dev>
References: <90223@nixpkgs.nixlore.dev> <90223.rc439787826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90223#discussion_r440082687
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -280,6 +280,7 @@ rec {
>      windows = { execFormat = pe;      families = { }; };
>      ghcjs   = { execFormat = unknown; families = { }; };
>      genode  = { execFormat = elf;     families = { }; };
> +    unknown = { execFormat = unknown; families = { }; };

I did some study of this, but did not find very convincing solution to what the OS should be called.

Regarding the `unknown` OS though, it has been widely used in the wasm cross-compilation target.
In fact it is present in the code mentioned at the top of this file http://llvm.org/doxygen/Triple_8cpp_source.html
`case UnknownOS: return "unknown";`
(Also there is no `none` option).

Nevertheless  at this stage getting this correct is not even that important. If `wasm32-unknown-none-musl` is the one which works without adding `unknown` to the OS list, I am ok with it. Only when the changes are being upstreamed to ghc this will have to be fixed properly.
