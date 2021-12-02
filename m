From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-system-extensions: WIP
Date: Thu, 02 Dec 2021 15:44:24 +0000
Message-ID: <148235.c984748543@nixpkgs.nixlore.dev>
In-Reply-To: <148235@nixpkgs.nixlore.dev>
References: <148235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148235#issuecomment-984748543
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would be interested in the approach you would use to automate the check that vscode still works and that the extensions were effectively loaded (vscode being a gui).

Probably something like: 

* Install an extension using the mechanism proposed here
* Verify that that works (By checking that it is enabled in the extensions view?)
* Install an extension from the store
* Verify that that works (dito)

We'd test this the same way we currently test gui applications, including vscodium: by just simulating keypresses, see https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/vscodium.nix
