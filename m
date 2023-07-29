From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC 148 survey
Date: Sat, 29 Jul 2023 10:27:29 +0000
Message-ID: <238579.c1656699610@nixpkgs.nixlore.dev>
In-Reply-To: <238579@nixpkgs.nixlore.dev>
References: <238579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238579#issuecomment-1656699610
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, this is great research! I was kind-of opposed to `<|`, but the few examples you gave really show quite a bit of potential. Especially when lots of parentheses and functions like `flip` are involved, understanding the flow of data takes a lot of brain power, and pipelines with `|>` make that flow incredibly clear.

One thing that I feel should be considered are examples from outside nixpkgs. That's not a criticism, I think nixpkgs was a good space to analyze, but I think especially the point that this change would mostly benefit advanced users may be the result of the chosen dataset.

As a beginner user, you're not just downloading a few packages, you also want to start writing `shell.nix` + `default.nix` or `flake.nix` for your repository, and that requires you read files and apply a few patches to support both development environments and building:
```nix
  config-file = pkgs.writeText
    "lighttpd.conf"
     (with builtins;
      replaceStrings [ "./result" ] [ "${self.packages.${system}.app}" ] (readFile ./lighttpd.conf));
  };
```
that is a *very basic* usecase that benefits massively from a pipe-operator:
```nix
  config-file = with builtins;
    readFile ./lighttpd.conf
    |> replaceStrings [ "./result" ] [ "${self.packages.${system}.app}" ]
    |> pkgs.writeText "lighttpd.conf";
```
The same happens in NixOS configurations. I helped [a user on the forum who *just* wanted to prepend a comment/metadata block to a yaml file](https://discourse.nixos.org/t/how-to-create-generic-yaml-toml-ini-files/29797/10?u=ifreilicht), and so I wrote a utility function for that:
```nix
yamlWithLeadingComment = comment: attrs: 
  (pkgs.concatText "yaml-with-leading-comment" [ 
    (builtins.toFile "comment-block" comment) 
    ((pkgs.formats.yaml {}).generate "data-block" attrs) 
  ]);
```
which becomes:
```nix
yamlWithLeadingComment = comment: attrs: [
    (comment |> builtins.toFile "comment-block")
    (attrs |> (pkgs.formats.yaml {}).generate "data-block")
  ] |> pkgs.concatText "yaml-with-leading-comment";
```
And while this code isn't *shorter*, the big difference to me is that I can find the function arguments more quickly in the function body. They become the first and most important information in a call, not the last and most hidden, and the flow of information is the same as the flow of execution and reading flow, which makes this much less jarring to read in my opinion.

Maybe this is not actually a *basic* use-case anymore. But I do think usecases outside of nixpkgs are somewhat different to inside nixpkgs.
