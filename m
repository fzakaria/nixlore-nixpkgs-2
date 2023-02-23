From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordo: init at unstable-2023-04-07
Date: Thu, 23 Feb 2023 15:16:22 +0000
Message-ID: <210667.c1441961477@nixpkgs.nixlore.dev>
In-Reply-To: <210667@nixpkgs.nixlore.dev>
References: <210667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210667#issuecomment-1441961477
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about [clipboard support](https://github.com/ayn2op/discordo#linux-clipboard-support)?
> 
> Should add them to `buildInputs`.

Adding them to `buildInputs` won't do anything because they are needed at runtime. We could `wrapProgram` the main binary in the derivation to always have those in `PATH`, though

Something like:

```nix
buildGoModue rec {
  #stuff...
  nativeBuildInputs = [ makeWrapper ];
  #stuff...
  postInstall = ''
    wrapProgram $out/bin/discordo \
      --prefix PATH : ${lib.makeBinPath [ xsel wl-clipboard ]}
  '';
}
```
