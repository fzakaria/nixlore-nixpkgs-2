From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Thu, 24 Aug 2023 04:59:04 +0000
Message-ID: <199599.c1691003314@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1691003314
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is causing a build issue (at least on staging-next)

```
building Nix...
building the system configuration...
error:
       … while calling the 'head' builtin

         at /home/fabian/Development/Open/nixpkgs/main/lib/attrsets.nix:820:11:

          819|         || pred here (elemAt values 1) (head values) then
          820|           head values
             |           ^
          821|         else

       … while evaluating the attribute 'value'

         at /home/fabian/Development/Open/nixpkgs/main/lib/modules.nix:800:9:

          799|     in warnDeprecation opt //
          800|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          801|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: cannot convert a function to JSON

       at /home/fabian/Development/Open/nixpkgs/main/nixos/modules/security/wrappers/default.nix:8:21:

            7|
            8|   securityWrapper = sourceProg : pkgs.callPackage ./wrapper.nix {
             |                     ^
            9|     inherit sourceProg;
```

Investigating a possible fix. (Reverting this merge locally allowed me to rebuild my config)
