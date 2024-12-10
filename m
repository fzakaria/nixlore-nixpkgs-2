From: "lychronicity" <lychronicity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: Nushell configuration
Date: Tue, 10 Dec 2024 09:20:14 +0000
Message-ID: <193880.c2530945049@nixpkgs.nixlore.dev>
In-Reply-To: <193880@nixpkgs.nixlore.dev>
References: <193880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193880#issuecomment-2530945049
X-GitHub-Login: lychronicity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@askeladd123  Regarding my comment prior:
> Sure, you can find my config [here](https://gitlab.com/Lychronicity/onnix). Happy to answer any questions.

This config is actually very out of date; my apologies.  I don't currently have an up-to-date config available that is public as I'm still experimenting with secret management and don't feel comfortable publishing it yet.

Regarding PATH/binaries issue I had mentioned prior (PATH not being setup/loaded correctly when setting nushell as the default user shell), this was actually an issue that was occurring when running NixOS under WSL (which I do since I was working on a Windows machine).  This has since been fixed in nix-community/NixOS-WSL#399.  After being resolved, everything has worked fine for me.  All I do to set the default shell to nushell is set the following [NixOS configuration option](https://search.nixos.org/options?channel=unstable&show=users.users.%3Cname%3E.shell&from=0&size=50&sort=relevance&type=packages&query=shell).  For example, `users.users.alice.shell = pkgs.nushell;`

As for actually configuring nushell, I use the aforementioned [module from home-manager ](https://home-manager-options.extranix.com/?query=programs.nushell&release=master).  Which in my case, my config looks like the following:
```nix
programs.nushell = {
  enable = true;
  configFile.source = ./config.nu;
  envFile.source = ./env.nu;
};
```
Hopefully this info helps.  Feel free to send an email my way if you've got further questions.  I'd like to keep further discussion of my PATH related issues and config out of this thread since my issue was-to my surprise-pretty much entirely unrelated.
