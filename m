From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate does not support features with spaces
Date: Fri, 08 Apr 2022 04:01:22 +0000
Message-ID: <90605.c1092418079@nixpkgs.nixlore.dev>
In-Reply-To: <90605@nixpkgs.nixlore.dev>
References: <90605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90605#issuecomment-1092418079
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a crate provides a feature with a space and it is enabled, the feature is incorrectly passed to the rustc command. Moreover CARGO_FEATURE_* is not set correctly.

In cargo code there's an `envify` function that it uses to set `CARGO_FEATURE_*`. All this function does is replace `-` with `_` which is something we do already in nixpkgs.

Is a feature with a space in it a valid name to start with, according to cargo?
