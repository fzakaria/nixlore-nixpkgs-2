From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option coredump with std::bad_alloc
Date: Sun, 01 Oct 2023 15:31:52 +0000
Message-ID: <100081.c1742116408@nixpkgs.nixlore.dev>
In-Reply-To: <100081@nixpkgs.nixlore.dev>
References: <100081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100081#issuecomment-1742116408
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still coredump but may not be the same cause:

```
=> nixos-option 
terminate called after throwing an instance of 'nix::ThrownError'
  what():  error:
       … while evaluating the attribute 'options'

         at /nix/store/i6hq63805y784dml4j8pgkrz3lryxzld-source/nixos/default.nix:15:17:

           14| {
           15|   inherit (eval) pkgs config options;
             |                 ^
           16|

       … while evaluating the attribute 'options'

         at /nix/store/i6hq63805y784dml4j8pgkrz3lryxzld-source/lib/modules.nix:319:9:

          318|         _type = "configuration";
          319|         options = checked options;
             |         ^
          320|         config = checked (removeAttrs config [ "_module" ]);

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: file 'nixos-config' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «none»:0: (source not available)
Aborted (core dumped)
```
