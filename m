From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust `wasm32-unknown-unknown` backend
Date: Sun, 27 Feb 2022 16:25:03 +0000
Message-ID: <89426.c1053606194@nixpkgs.nixlore.dev>
In-Reply-To: <89426@nixpkgs.nixlore.dev>
References: <89426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89426#issuecomment-1053606194
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I have managed to get this working here: https://gitlab.com/kevincox/word-store/-/blob/dcfe5a8fca6de4d49cae016acc91948365087dac/default.nix

The core is:
```nix
import <nixpkgs> {
	overlays = [
		(self: super: {
			rustc = (super.rustc.override {
				stdenv = self.stdenv.override {
					targetPlatform = super.stdenv.targetPlatform // {
						parsed = {
							cpu = { name = "wasm32"; };
							vendor = {name = "unknown";};
							kernel = {name = "unknown";};
							abi = {name = "unknown";};
						};
					};
				};
			}).overrideAttrs (attrs: {
				configureFlags = attrs.configureFlags ++ ["--set=build.docs=false"];
			});
		})
	];
}
```
Note that the docs are failing to build on this target, IDK if that is a packaging bug or an upstream bug but just remove that bit to see the issue. It was something about a reference to a unix-only module failing to resolve because it (correctly) isn't available.
