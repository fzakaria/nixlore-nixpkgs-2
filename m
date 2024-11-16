From: "Blezz-tech" <Blezz-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option crashes when used to list every option in NixOS
Date: Sat, 16 Nov 2024 16:24:45 +0000
Message-ID: <247255.c2480642137@nixpkgs.nixlore.dev>
In-Reply-To: <247255@nixpkgs.nixlore.dev>
References: <247255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247255#issuecomment-2480642137
X-GitHub-Login: Blezz-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have same issue

```
~/downloads ❯ nixos-option
terminate called after throwing an instance of 'nix::ThrownError'
  what():  error:
       … while evaluating the attribute 'options'

         at /nix/store/4r8s42c9mwfvgdlxv0izb1cmlzrsb5nz-source/nixos/default.nix:15:17:

           14| {
           15|   inherit (eval) pkgs config options;
             |                 ^
           16|

       … while evaluating the attribute 'options'

         at /nix/store/4r8s42c9mwfvgdlxv0izb1cmlzrsb5nz-source/lib/modules.nix:333:9:

          332|         _type = "configuration";
          333|         options = checked options;
             |         ^
          334|         config = checked (removeAttrs config [ "_module" ]);

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: file 'nixos-config' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «none»:0: (source not available)
zsh: abort (core dumped)  nixos-option
```
