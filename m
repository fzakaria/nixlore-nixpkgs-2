From: "lbpdt" <lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: expose conf / streamScript in passthru
Date: Sun, 21 Mar 2021 16:07:58 +0000
Message-ID: <116119.c803611885@nixpkgs.nixlore.dev>
In-Reply-To: <116119@nixpkgs.nixlore.dev>
References: <116119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116119#issuecomment-803611885
X-GitHub-Login: lbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can understand how exposing internals is not ideal but I didn't find another way of solving my problem. Maybe you will have an idea though...

Here's my problem: similar to how each derivation maps to a unique hash in the store, I would like to ensure that an image tag uniquely identifies an image build. If that property holds, it implies that images can be immutable on our docker registry, as you would never have a valid reason for overwriting an image tag on the registry. Indeed if the image tag you want to push is already on the registry, you have the guarantee that it is the same as your local one.

To implement this, we expose `conf` and `stream` from `streamLayeredImage` and write a wrapper around it. That wrapper updates `conf` by suffixing `repo_tag` with a unique string based on the hash of the `streamLayeredImage` derivation in the store. That way, each unique invocation of `streamLayeredImage` creates a unique image tag.

Would you see another way of implementing this without exposing the internals of `streamLayeredImage`?
