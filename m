From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave.buildEnv: Handle better no packages situation
Date: Sun, 23 May 2021 04:18:10 +0000
Message-ID: <123984.r666227362@nixpkgs.nixlore.dev>
In-Reply-To: <123984@nixpkgs.nixlore.dev>
References: <123984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123984#pullrequestreview-666227362
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks and functions correctly, but not when everything is done, not quite as nice as it could be. I imagine that when someone opens Octave after building an environment using `octave.withPackages(ps: [])`, it should just work when you enter either the CLI or the GUI. 
When I started Octave in the CLI, I was greeted with 
`error: pkg: cannot create file /nix/store/pzyyhdl9xhb64hmalmvg2hz8n8s3gh7m-octave-6.2.0-env/.octave_packages`.

This is because no `extraLibs` are being passed, and the `.octave_packages` file is not being written/created, but is expected.  Normally, the values in this file are set because of a parameter passed during Octave's `pkg local_list` command. Because this file must live in the nix-store, which is read-only, Octave does not like this because Octave's default behavior will be to create the file if it does not exist.
I imagine the easiest way to handle this is to write an empty `.octave_packages` file when building an environment with no packages specified.
This is over in `build-env.nix`.
