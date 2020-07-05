From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeular: init at 3.4.1
Date: Sun, 05 Jul 2020 19:17:49 +0000
Message-ID: <92286.c653927849@nixpkgs.nixlore.dev>
In-Reply-To: <92286@nixpkgs.nixlore.dev>
References: <92286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92286#issuecomment-653927849
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not use appimage-run inside nixpkgs, it is meant exclusively for interactive use.

- All other packages finish their installation at build-time, with appimage-run the application needs to extract on the first execution
- This extraction happens for every user, unnecessarily increasing storage requirements
- There is no garbage collection for the extraction target
- The extraction target is in writable storage, when it could be extracted into the immutable nix store

You should instead use `appimageTools.wrapType2`, which also accepts the `extraPkgs` argument.
[The documentation](https://nixos.org/nixpkgs/manual/#sec-pkgs-appimageTools) might be helpful, and you can reply here if you encounter any trouble with it.
