From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby - gems are incompatible with other patch-level versions of ruby
Date: Thu, 13 Apr 2023 15:48:35 +0000
Message-ID: <225012.c1507201687@nixpkgs.nixlore.dev>
In-Reply-To: <225012@nixpkgs.nixlore.dev>
References: <225012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225012#issuecomment-1507201687
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been mitigating it by overriding GEM_HOME to include nix's derivation hash, so my gems get installed to, eg, 
`~/.gem/ruby/ppaf93qzk1dx2zal81js8m91snfz48z8-ruby-3.1.4/` -

```nix
let gemHome = "$HOME/.gem/ruby/${builtins.baseNameOf ruby}"; in {

# ...

  shellHook = ''
    export GEM_HOME="${gemHome}";
    export GEM_PATH="${gemHome}";
  '';
}
```
