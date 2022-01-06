From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add parinfer-rust
Date: Thu, 06 Jan 2022 18:13:10 +0000
Message-ID: <153215.c1006807311@nixpkgs.nixlore.dev>
In-Reply-To: <153215@nixpkgs.nixlore.dev>
References: <153215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153215#issuecomment-1006807311
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this really needed? You can use it already as a (neo)vim like this:
> 
> ```nix
> programs.neovim = {
>   plugins = [pkgs.parinfer-rust];
> }
> ```

Yea, may we should just make an alias from pkgs.parinfer-rust. The vim plugin closure is bigger:

```
[nix-shell:~/.cache/nixpkgs-review/pr-153215-1]$ nix path-info -Sh /nix/store/i5f4kjrf6bg3wayx5a4yqaprwdbjzdk9-parinfer-rust-0.4.3
/nix/store/i5f4kjrf6bg3wayx5a4yqaprwdbjzdk9-parinfer-rust-0.4.3	  33.3M

[nix-shell:~/.cache/nixpkgs-review/pr-153215-1]$ nix path-info -Sh /nix/store/621yvflifahw9m2pd77xa1sd8ayr9zxn-vimplugin-parinfer-rust-0.4.3
/nix/store/621yvflifahw9m2pd77xa1sd8ayr9zxn-vimplugin-parinfer-rust-0.4.3	  35.0M
```

and the plugin hardcodes a store path, so there's not much closure shrinking we can do
