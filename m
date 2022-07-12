From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` causes infinite recursion
Date: Tue, 12 Jul 2022 09:54:11 +0000
Message-ID: <181009.c1181559862@nixpkgs.nixlore.dev>
In-Reply-To: <181009@nixpkgs.nixlore.dev>
References: <181009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181009#issuecomment-1181559862
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think putting that behind an enable option would not make much difference?

for this module, yes. what you've got there are mostly non-local effects due to interdependencies between modules, and those will have to be resolved with eg `defaultText`. it's okay to import that when needed since it doesn't use specialArgs

> The infinite recursion still persists e.g. on kartoffel. I added: restic-exporter.nixosModules.default below [this line](https://github.com/pinpox/nixos/blob/main/flake.nix#L154) and removed the import in all other places.

that's what we did and it eval'd fine. :thinking: 

> how are modules defined here supposed to be used?

if every module has an `enable` option you don't *need* `specialArgs` for them at all, you can list them directly in the `nixosSystem` call without importing them. they'll be available but not enabled, just like the myriad of nixos modules that are always present but disabled—you only get into trouble once you have conflicting option names, and in that case you could replace your `configuration.nix` with a function that instead creates (at least some of) the arguments to `nixosSystem`.

> Lastly, is there any way to just exclude the lollypops module from the documentation to avoid conflicts?

not really. we probably shouldn't add that facility either because it'd just be papering over a problem rather than addressing the root cause.
