From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Fri, 14 May 2021 04:25:45 +0000
Message-ID: <122374.c840997537@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-840997537
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/beam This message is just for information purposes, it's just a summary of this PR in case you are interested. If you are busy, feel free to ignore.

This PR restores the buildMix function. The purpose being to use it to build dependencies of mix project. This is one of the necessary steps toward having mix2nix inside nixpkgs.
In my opinion this PR is ready to be merged. Me and @ydlr have extensively tested it.
What it does is essentially this
- add the buildInputs attributes for the dependencies inside buildMix to the ERL_LIBS path, this is how mix will find the compiled dependencies. 
- running `mix compile --no-deps-check` will use the dependencies found in ERL_LIBS path.
- There was previously a mix-bootstrap escript that was adding symlinks inside the _build directory. We found that behavior to not be needed and completely did away with the script.

Should you want to point out something that we have missed, or ask for more time to test, you can just post a comment in this PR. I will leave this open until monday to give people enough time to react.

I didn't think you would be interested in the day to day managing of a PR, if you are interested, feel free to let me know.

cc @minijackson @cw789 @afontaine you might be interested in this.
