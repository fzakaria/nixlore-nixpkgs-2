From: "kephas" <kephas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create-elm-app doesn't work out of the box (fails to copy read-only directory)
Date: Mon, 21 Jun 2021 13:26:28 +0000
Message-ID: <126916.c865032280@nixpkgs.nixlore.dev>
In-Reply-To: <126916@nixpkgs.nixlore.dev>
References: <126916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126916#issuecomment-865032280
X-GitHub-Login: kephas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The culprit seems to be `mkDirAndCopy` who chmods the destination to match the source, but when the source is in the Nix store, it is not writable. It seems a bug of `fs-extra` to chmod in such a way that you could not write…
