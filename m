From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumblebee-status: init at 2.2.0
Date: Tue, 12 Sep 2023 22:35:51 +0000
Message-ID: <254772.r1623280632@nixpkgs.nixlore.dev>
In-Reply-To: <254772@nixpkgs.nixlore.dev>
References: <254772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254772#pullrequestreview-1623280632
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Very clean job, nice!

One thing I don't understand is why you chose to have a list of plugins. Both the [filtering](https://github.com/NixOS/nixpkgs/pull/254772/files#diff-84a01a5fa30a3465ba9c53b0c37cd7884521371b5c98d8dfea1b421d980c2867R25-R29) and [generation of the list of names of plugins](https://github.com/NixOS/nixpkgs/pull/254772/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R32929) are a little unwieldy. If `plugins.nix` would expose an attribute set, consuming them would be `selectedPlugins = lib.filterAttrs (name: _: builtins.elem name withPlugins) allPlugins`, a list of plugins names would be `allPluginNames = builtins.attrNames allPlugins` and you might even be able to get rid of all the `name = "..."` noise in `plugins.nix`. In case you have a good reason (which apparently I do not comprehend), just ignore this comment.

Reviewed-by: lorenzleutgeb <lorenzleutgeb@users.noreply.github.com>
