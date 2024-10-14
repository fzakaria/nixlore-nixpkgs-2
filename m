From: "badele" <badele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option crashes when used to list every option in NixOS
Date: Mon, 14 Oct 2024 21:00:15 +0000
Message-ID: <247255.c2412336405@nixpkgs.nixlore.dev>
In-Reply-To: <247255@nixpkgs.nixlore.dev>
References: <247255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247255#issuecomment-2412336405
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have same issue

```text
terminate called after throwing an instance of 'nix::ThrownError'
  what():  error:
       … while evaluating the attribute 'options'

         at /home/badele/.nix-defexpr/channels/nixpkgs/nixos/default.nix:15:17:

           14| {
           15|   inherit (eval) pkgs config options;
             |                 ^
           16|

       … while evaluating the attribute 'options'

         at /home/badele/.nix-defexpr/channels/nixpkgs/lib/modules.nix:319:9:

          318|         _type = "configuration";
          319|         options = checked options;
             |         ^
          320|         config = checked (removeAttrs config [ "_module" ]);

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: file 'nixos-config' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «none»:0: (source not available)
[1]    52351 IOT instruction (core dumped)  nixos-option
```
