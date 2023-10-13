From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOs: environment variables can't be reordered
Date: Fri, 13 Oct 2023 09:01:45 +0000
Message-ID: <258127.c1761168754@nixpkgs.nixlore.dev>
In-Reply-To: <258127@nixpkgs.nixlore.dev>
References: <258127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258127#issuecomment-1761168754
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not that I mind having such a feature - [home manager already has this in the form of DAGs](https://nix-community.github.io/home-manager/#sec-option-types) for some settings like ssh match blocks and such. It can definitely solve some problems. But the two problems you are listing sounds like they could be solved in simpler ways.

1. If I understand this error correctly, it's caused by bash having side effects when setting some kinds of environment variables. In this case, `LC_*` causes the side effect to error because bash doesn't know where to find locales? I think these "side-effects-in-shell" type variables are edge cases, which should probably be dealt with by manually putting the offending variables at the top of the file in the module (or in some earlier stage of initialization), rather than creating a framework for ordering environment variables. For any other program, these will already be set when it launches.

2. Would you mind using nix for the `XDG_CONFIG_HOME` reference?

```nix
environment.sessionVariables = rec {
  XDG_CONFIG_HOME       = "\$HOME/.custom_config_path";
  WGETRC                = "${XDG_CONFIG_HOME}/wget";
  
  # could also be this if defined in two different locations
  WGETRC                = "${config.environment.sessionVariables.XDG_CONFIG_HOME}/wget";
};
```
