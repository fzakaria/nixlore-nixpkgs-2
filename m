From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When updating `nixpkgs-check-by-name`, it should be run on Nixpkgs
Date: Mon, 15 Jan 2024 16:24:57 +0000
Message-ID: <256789.c1892470315@nixpkgs.nixlore.dev>
In-Reply-To: <256789@nixpkgs.nixlore.dev>
References: <256789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256789#issuecomment-1892470315
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree that for the PR checking, the currently implemented approach is fine. However, I think it is still good to have the "simple" version that doesn't refer to other Nixpkgs / channels as a `tests` attribute.

The point of this is not to catch CIs, but to just sanity check with hydra after the fact that everything worked out the way it should. The impure tricky business with channels is still necessary, but the idea is that it is an *optimization* and the simple self-contained `tests.<blah>` version is the *reference implementation* that ultimately defines the behavior we want.
