From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocoapods: 1.10.1 -> 1.10.2
Date: Tue, 07 Sep 2021 10:32:53 +0000
Message-ID: <134396.rc703389621@nixpkgs.nixlore.dev>
In-Reply-To: <134396.patch.174705b56cf1@nixpkgs.nixlore.dev>
References: <134396@nixpkgs.nixlore.dev> <134396.patch.174705b56cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134396#discussion_r703389621
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/cocoapods/Gemfile-beta.lock b/pkgs/development/mobile/cocoapods/Gemfile-beta.lock
> @@ -28,66 +32,68 @@ GEM
> [...]
>        claide (>= 1.0.2, < 2.0)
>        colored2 (~> 3.1)
>        nanaimo (~> 0.3.0)
> +      rexml (~> 3.2.4)
> +    zeitwerk (2.4.2)
> 
>  PLATFORMS
> -  ruby

This breaks Cocoapods on any other platforms than `arm64-darwin-20`:
```
[nix-shell:~]$ pod --version
Traceback (most recent call last):
	3: from /nix/store/gpdhjclychkaa79jrxppbggklrfy4l54-cocoapods-1.10.2/bin/pod:18:in `<main>'
	2: from /opt/nix/store/lgpws4n8vn3576wmp37j03q78z5ys6bl-bundler- 
2.2.20/lib/ruby/gems/2.7.0/gems/bundler-2.2.20/lib/bundler.rb:143:in `setup'
	1: from /opt/nix/store/lgpws4n8vn3576wmp37j03q78z5ys6bl-bundler- 
2.2.20/lib/ruby/gems/2.7.0/gems/bundler-2.2.20/lib/bundler/definition.rb:444:in `validate_runtime!'
/opt/nix/store/lgpws4n8vn3576wmp37j03q78z5ys6bl-bundler-2.2.20/lib/ruby/gems/2.7.0/gems/bundler- 
2.2.20/lib/bundler/definition.rb:475:in `validate_platforms!': Your bundle only supports platforms ["arm64-darwin-20"] but your local platform is x86_64-darwin-17. Add the current platform to the lockfile with `bundle lock --add-platform x86_64-darwin-17` and try again. (Bundler::ProductionError)
```
