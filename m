From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: precompile all trampolines
Date: Sat, 20 Feb 2021 06:36:37 +0000
Message-ID: <113592.c782572269@nixpkgs.nixlore.dev>
In-Reply-To: <113592@nixpkgs.nixlore.dev>
References: <113592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113592#issuecomment-782572269
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I'm not comfortable with the emacs dev list, and the skeleton of `report-emacs-bug` with nix is enormous due to the `load-path` shadows.

I further tracked the issue down to the behavior of `equal`. If, in that function I linked, the `equal` is changed to `string-equal`, then it behaves correctly with the native compiler, byte compiler, and interpreter. This does leave me in a bit of a pickle as it's not obviously a bug in `lsp-mode`, but the workaround there is so simple that this discrepancy is probably not critical for emacs itself.

I also can't explain how these changes you've done with trampolines have been tickling this issue for me. If nobody else is seeing anything odd with `equal`, then it's probably something unique to nix + my configuration.
