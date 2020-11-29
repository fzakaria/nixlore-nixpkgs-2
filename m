From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC fixing build-mix
Date: Sun, 29 Nov 2020 10:45:23 +0000
Message-ID: <105002.c735373688@nixpkgs.nixlore.dev>
In-Reply-To: <105002@nixpkgs.nixlore.dev>
References: <105002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105002#issuecomment-735373688
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also coming late to the discussion (sorry), but I spent some time yesterday trying to package [Mobilizon](https://framagit.org/framasoft/mobilizon/), and have managed to build the Elixir part. It needed some changes in the buildMix and I did it without knowing @hauleth's project, which is much better than my small modifications!

Some thoughts, though:

I have tried to use [mixnix](https://gitlab.com/manveru/mixnix/) to avoid the fixed output derivation, but I had two problems:

- The `mix.lock` file is to my knowledge neither stable (as said @happysalada) nor documented, so I had to modify mixnix so that it could take in the new format
- mixnix tries to compile the dependencies, but Elixir can execute arbitrary code at build time, so it makes fixing "sneakiness" very difficult without modifying the generated `mix.nix` file. This also means that having an Elixir overlay with compiled dependencies might be very difficult...

In the case of Mobilizon, some dependencies depend on git, cmake, and other things. We also have the dependency [`ex_cldr`](https://github.com/elixir-cldr/cldr) which downloads some locale files at build time. With the `mixSha256` method, it is very easy to fix, we specify the buildInputs in the package derivation, and we can download the locale files in advance, and place them in the right directory of the dependency.

But like the rust nixpkgs ecosystem, we could have both the fixed-output derivation method and the generator method (`carnix` for Rust). I'm not sure whether this is a good idea to split the packaging method, though.

I'm exited to have a build-mix with dependencies, with that I just need to make the yarn2nix work, and we could have a nice event organization software :smiley:
