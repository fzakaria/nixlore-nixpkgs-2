From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Provide an update script.
Date: Tue, 12 Jul 2022 19:42:18 +0000
Message-ID: <180827.c1182385659@nixpkgs.nixlore.dev>
In-Reply-To: <180827@nixpkgs.nixlore.dev>
References: <180827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180827#issuecomment-1182385659
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The usage of `nix hash to-sri` is a flakes command and doesn't work on stable nix.
> 
> Is there a stable nix command that can do this? If not, our best bet is probably just adding `--experimental-features nix-command`.

`nix-prefetch-url` is commonly used to calculate the hash for a remote file, it's not the same as converting the hash format but works on stable nix.



> > Another note is that I'm against keeping the version and the hash in that
> > single JSON file since I like having the version and hash declared in the
> > same place as the rest of the extensions and such.
> 
> What do you have in mind then ? How would you see the thing ideally ?

I was thinking to keep them as separate files as we have today and patch those files as is. That's how most of the update scripts works (unless it's huge auto-generated files using whatever2nix converters).
