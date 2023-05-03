From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Wed, 03 May 2023 14:01:36 +0000
Message-ID: <228422.c1533084235@nixpkgs.nixlore.dev>
In-Reply-To: <228422@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#issuecomment-1533084235
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also accounting for label changes now, in which case I purge the existing registration to make the runner fail, as a new token needs to be inserted, to apply the labels.

Lastly we should probably talk about the proper runtime environments, that users will want to have, so that actions like `checkout`, `cachix/install-nix-action`, etc. will work.

One idea was to provide an image based on https://github.com/nix-community/docker-nixpkgs, that includes e.g. `bash` and `nodejs`. Really wondering how feasible that is. There is an [open issue for arm64 support](https://github.com/nix-community/docker-nixpkgs/issues/46), as currently all provided images are x86_64-only.
