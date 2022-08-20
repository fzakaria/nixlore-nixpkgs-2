From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub cannot unpack for a certain repo
Date: Sat, 20 Aug 2022 12:01:37 +0000
Message-ID: <187570.c1221302033@nixpkgs.nixlore.dev>
In-Reply-To: <187570@nixpkgs.nixlore.dev>
References: <187570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187570#issuecomment-1221302033
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
nix-repl> version = "0.9.1" 

nix-repl> src = fetchFromGitHub {
              owner = "qdrant";
              repo = "qdrant";
              rev = "v${version}";
              sha256 = "";
            }

nix-repl> src.url
"https://github.com/qdrant/qdrant/archive/v0.9.1.tar.gz"
```
And indeed visiting `https://github.com/qdrant/qdrant/archive/v0.9.1.tar.gz` gives text
```
the given path has multiple possibilities: #<Git::Ref:0x00007f273a638018>, #<Git::Ref:0x00007f273a63e418>
```
Ideally, `fetchFromGitHub` would show more informative error message.
