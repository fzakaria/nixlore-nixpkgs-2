From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unknown setting 'extra-sandbox-paths'
Date: Tue, 03 Nov 2020 14:33:06 +0000
Message-ID: <102632.c721152008@nixpkgs.nixlore.dev>
In-Reply-To: <102632@nixpkgs.nixlore.dev>
References: <102632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102632#issuecomment-721152008
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I find the issue 

Seems is related to nixFlakes entry in configuration.nix

```sh
    nix.package = pkgs.nixFlakes;
    nix.extraOptions = ''
      experimental-features = nix-command flakes 
      '';
```
