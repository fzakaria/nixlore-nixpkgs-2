From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lambdabot: apply upstream patches for GHC 9.0.2 support
Date: Tue, 22 Mar 2022 11:03:22 +0000
Message-ID: <165014.c1075030620@nixpkgs.nixlore.dev>
In-Reply-To: <165014@nixpkgs.nixlore.dev>
References: <165014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165014#issuecomment-1075030620
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay that’s already better.

Now, there is one thing I should have warned you about. We try to not accumulated patches in nixpkgs, but rather use `pkgs.fetchpatch` to pull the patch from github. There are various examples in configuration-common.nix.

Since you are patching different packages in the same commit, if I am not mistaken, this would be a bit finnicky with fetchpatch.
You would need a combination of the `stripLen = 2, extraPrefix = ""` and `includes = [ ... ]` or something like that. And be careful since this is a fixed output derivation you will need to invalidate the hash everytime you modify one of those parameters.

Do you want to try that? If it’s too annoying, I think I could be convinced to merge this as is …
