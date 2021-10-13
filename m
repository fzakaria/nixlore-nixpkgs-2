From: "sevanspowell" <sevanspowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using "ncurses" in LD_LIBRARY_PATH fails
Date: Wed, 13 Oct 2021 03:22:35 +0000
Message-ID: <141323.c941880873@nixpkgs.nixlore.dev>
In-Reply-To: <141323@nixpkgs.nixlore.dev>
References: <141323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141323#issuecomment-941880873
X-GitHub-Login: sevanspowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, in the project at least, nixpkgs is pinned to a specific revision, no channels are used (AFAICT).

Something like this is a viable workaround, I wonder if that sheds any light on the issue?

```
mkShell rec {
  name = "some-env";
  
  ...
  CABAL_LD_LIBRARY_PATH = lib.makeLibraryPath libs;
  shellHook = ''
    echo "Running shellHook"
    export LD_LIBRARY_PATH=$CABAL_LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
  '';
}

```
