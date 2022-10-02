From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: unstable-2022-07-24 -> unstable-2022-07-29, refactor
Date: Sun, 02 Oct 2022 06:47:29 +0000
Message-ID: <185866.c1264567117@nixpkgs.nixlore.dev>
In-Reply-To: <185866@nixpkgs.nixlore.dev>
References: <185866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185866#issuecomment-1264567117
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I'm using different approach for removing dependency on `.git` directory on my flake file for ble.sh.
Just removing `git submodule update` instruction from makefile in `patchPhase` like this:

```nix
pkgs.stdenv.mkDerivation {
  name = "ble.sh";
  src = ble-sh;
  patchPhase = ''
    sed -iE "/git submodule update/d" GNUmakefile
  '';
  checkInputs = with pkgs; [ bash glibcLocales ];
  preCheck = "export LC_ALL=en_US.UTF-8";
  installFlags = [ "PREFIX=$(out)" ];
}
```

I'm not strongly suggesting to move to this approach. Sorry for getting back to the start of this discussion.
One of the pros of this approach is that we can use test phase from makefile. And that of cons is slower time of installation.
It might be better to use a standard patch file from `diff` instead of `sed`.

Does anyone have some thoughts about this? If nobody does, let's go with the current PR.
