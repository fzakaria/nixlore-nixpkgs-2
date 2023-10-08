From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor pianoteq.
Date: Sun, 08 Oct 2023 18:41:46 +0000
Message-ID: <256927.c1752126936@nixpkgs.nixlore.dev>
In-Reply-To: <256927@nixpkgs.nixlore.dev>
References: <256927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256927#issuecomment-1752126936
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any other packages in the nix store that have to solve similar problems?
> In this case, the problem being, we can't even download the binary without credentials.

Yes like I said I roughly copied the solution here from [fetchFromGitHub](https://github.com/NixOS/nixpkgs/blob/f3719756b550113c1acbbab00c89a56fb77256f2/pkgs/build-support/fetchgithub/default.nix#L32-L44).
See also:
- https://github.com/NixOS/nixpkgs/blob/26a7cb60c57b9802da3eca617945feb04ef05fb5/pkgs/build-support/fetchurl/default.nix#L81
- https://nixos.org/manual/nix/stable/command-ref/conf-file.html?highlight=netrc#conf-netrc-file
- https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-impureEnvVars

It might be possible to use a netrc file to provide the credentials instead (though it seems to be designed for HTTP basic auth)

>  If something goes wrong with the credentials, for whatever authentication reason, then it's possible for your entire configuration to stop building.

Hmm tbh I don't see how this is an issue? I mean it's just like with any other package? If it fails to build you fix it :slightly_smiling_face: 

> Downloading and installing on different computers. This might happen to someone who, say, uses a raspberry pi to use pianoteq, but wants to install it from their laptop.

This is an interesting scenario :+1: 

For the scope of this PR I'd recommend sticking to exporting functions so people can use `requireFile` when necessary.
