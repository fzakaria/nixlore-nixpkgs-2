From: "pfgray" <pfgray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: granted wrapper script throws return error
Date: Sat, 04 Jan 2025 16:37:50 +0000
Message-ID: <258867.c2571350747@nixpkgs.nixlore.dev>
In-Reply-To: <258867@nixpkgs.nixlore.dev>
References: <258867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258867#issuecomment-2571350747
X-GitHub-Login: pfgray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee , I recently took a stab at implementing the same thing you did, except for fish. The `granted` package actually has a `assume.fish` script separate from the `assume` executable, like you suggested (since fish requires different syntax).

One of the issues I ran up against was that the `granted` package from `nixpkgs` doesn't include that extra `assume.fish` script, so I had to override it to add it in the `installPhase`. Here's an example of what I did: https://github.com/pfgray/granted-home-manager-fish-module/blob/master/module.nix

I think this could go into the home-manager module itself, but do you think it would make sense to make a PR against nixpkgs to include `assume.fish` in the derivation output? or should that override live in the hm module itself?
