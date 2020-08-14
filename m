From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Store the customisation layer as a tarball
Date: Fri, 14 Aug 2020 11:08:29 +0000
Message-ID: <95409.c674022354@nixpkgs.nixlore.dev>
In-Reply-To: <95409@nixpkgs.nixlore.dev>
References: <95409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95409#issuecomment-674022354
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the test for arion to make sure its base image is built correctly, which seems to be still the case with this PR.
Whether the existing behavior is counter-intuitive, I don't know. `contents` in `buildImage` (not `buildLayeredImage`, I know) has the following doc:

> contents is a derivation that will be copied in the new layer of the resulting image. This can be similarly seen as `ADD contents/ /` in a Dockerfile. By default it's `null`.

It would be nice to be able to combine non-symlink files by listing derivations in `contents`. Those paths would have to be in the store in case of self-referencing outputs, but otherwise it's a waste of space.

For completeness I'll note here that you only need to use `contents` for adding to the _root_ filesystem. To add to the store, you can just reference them `config.Cmd`.
