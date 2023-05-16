From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make fetchFromGitHub & friends overridable
Date: Tue, 16 May 2023 19:39:07 +0000
Message-ID: <158968.c1550255926@nixpkgs.nixlore.dev>
In-Reply-To: <158968@nixpkgs.nixlore.dev>
References: <158968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158968#issuecomment-1550255926
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-prefetch seems to rely on `lib.functionArgs`, and this PR makes `lib.functionArgs pkgs.fetchFromGitHub` empty. Not sure why yet.

EDIT: simply because `makeOverridable f` doesn't inherit `f`'s `functionArgs` (it only passes them along to the `override` attribute). Do we want to change that?
