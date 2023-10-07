From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nls
Date: Sat, 07 Oct 2023 22:33:06 +0000
Message-ID: <259532.c1751844726@nixpkgs.nixlore.dev>
In-Reply-To: <259532@nixpkgs.nixlore.dev>
References: <259532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259532#issuecomment-1751844726
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like this:
```nix
{ symlinkJoin
, nickel
}:

symlinkJoin {
  name = "nls-${nickel.version}";
  pname = "nls";
  inherit (nickel) version;

  paths = [ nickel.nls ];

  meta = {
    inherit (nickel.meta) homepage changelog license maintainers;
    description = "A language server for the Nickel programming language";
    longDescription = ''
      The Nickel Language Server (NLS) is a language server for the Nickel
      programming language. NLS offers error messages, type hints, and
      auto-completion right in your favorite LSP-enabled editor.
    '';
  };
}
```
