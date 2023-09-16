From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: init at 0.4.4
Date: Sat, 16 Sep 2023 09:36:53 +0000
Message-ID: <253578.c1722189543@nixpkgs.nixlore.dev>
In-Reply-To: <253578@nixpkgs.nixlore.dev>
References: <253578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253578#issuecomment-1722189543
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried again `nixpkgs-review` with it and it still fails with this error saying tesseract wasn't found. Looking at your nix file it's because you put tesseract4 in `nativeBuildInputs`. Packages in `nativeBuildInputs` are only available during build time. You have to move it (and leptonica too I guess) to `propagatedBuildInputs`.
> 
> I suspect it worked for you because you used a nix-shell ? Next time try it with nix-build to be sure. You can also use nixpkgs-review.

I updated it. Ran `nix build ./#normcap` and ran the binary `./result/bin/normcap`, and it worked. I'm not using a nix-shell thou, so I do wonder why it worked, before I tested via `nix profile install ./#normcap`.
