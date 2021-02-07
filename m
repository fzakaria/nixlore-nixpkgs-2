From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *FlagsArray do not work as people expect them to
Date: Sun, 07 Feb 2021 14:30:49 +0000
Message-ID: <112054.c774683550@nixpkgs.nixlore.dev>
In-Reply-To: <112054@nixpkgs.nixlore.dev>
References: <112054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112054#issuecomment-774683550
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not just `buildGoModule` issue,  it happens with `stdenv.mkDerivation` too.

If you pass an attribute containing a list of strings to `mkDerivation`, Nix will intercalate the elements with spaces and pass the whole list to the builder as a single string. The builder will then only be able to extract a single item from `"${buildFlagsArray[@]}"`, containing all elements of the list concatenated together.

That means the single quotes in the original Nix expression got passed as literals (bash does not really interpret the values of variables passed to derivations), which is why it did not work. The [“fixed”](https://github.com/NixOS/nixpkgs/pull/112104) nebula only works because `buildFlagsArray` actually resolves into a single flag (even if the new quoting in the Nix expression is misleading).

That is why I recommend using `buildFlags` in Nix if you are certain your list items do not contain spaces. If any of them may contain spaces, you will have to resort to setting `buildFlagsArray` in Bash (e.g. in `preBuild`). Unfortunately, we cannot really do any better until we switch to [`__structuredAttrs`](https://github.com/NixOS/nixpkgs/pull/72074).
