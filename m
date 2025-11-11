From: "rhedgeco" <rhedgeco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.pushDownProperties` visibility change breaks external users
Date: Tue, 11 Nov 2025 01:07:04 +0000
Message-ID: <231427.c3514539955@nixpkgs.nixlore.dev>
In-Reply-To: <231427@nixpkgs.nixlore.dev>
References: <231427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231427#issuecomment-3514539955
X-GitHub-Login: rhedgeco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to chime in here with a use case that I am working with. I specifically use `unifyModuleSyntax` function. I have a module creation library that allows for streamlined multi-system module definitions.

One thing that I do is automatically generate certain options, and then based on those options enable/disable/modify the configuration.

```nix
# so this
{
  environment.systemPackages = [...];
}

# turns into this
{
  options.my-cool-module.enable = ...;

  config = lib.mkIf config.my-cool-module.enable {
    environment.systemPackages = [...];
  }
}
```

To extract the configuration while keeping everything in the module intact I have to distinguish between long-form and short-form module syntax. Here I use the `unifyModuleSyntax` to ensure that everything is consistent and nested where it should be, then extract the `config` key and wrap it in `mkIf`.

To the best of my knowledge, there is not another reasonable way for me to canonicalize the module format for this kind of transformation. If there is I would be especially happy to hear.
