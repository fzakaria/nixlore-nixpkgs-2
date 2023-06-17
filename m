From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-tkinter-loop: init at 0.8.1
Date: Sat, 17 Jun 2023 02:06:28 +0000
Message-ID: <235802.c1595578012@nixpkgs.nixlore.dev>
In-Reply-To: <235802@nixpkgs.nixlore.dev>
References: <235802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235802#issuecomment-1595578012
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So propagatedBuildInputs is a python-packaging specific way to both specify a buildInput and also provide those packages along for any package which references the provider?

`propagatedBuildInputs` is not specific to python, but this is how it works.
You may also be interested in this [Nix Pill](https://nixos.org/guides/nix-pills/basic-dependencies-and-hooks.html#idm140737319449296).

> IE referencing async-tkinter-loop would then make available both async-tkinter-loop and tkinter in the referencing python context?

Yes.

>  And my test package did not reveal this lack because it itself was already also specifying tkinter as a dependency?

Yes. That's why we need `pythonImportsCheck`.
