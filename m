From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Sun, 21 May 2023 20:44:29 +0000
Message-ID: <232679.c1556287481@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1556287481
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > well the default value for settings (checked in the repl):
>
> How did you check that @Lassulus ? Do you think it is even possible to truely set `default = {}`? I'd like to play with that too.
>
> I have proposed an alternative fix to this issue at #232969 - touching only the documentation for the `services.syncthing.settings` option instructing how to completely disable `syncthing-init.service`.

ah I just put raitos config in a file and ran `nix repl -I nixos-config=./raito.nix '<nixpkgs/nixos>'`. To get settings to be {} on default we would need to remove all the default values in the nested types, since the nested default values override the outer ones.
