From: "jcagui" <jcagui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Audacity_3.0.2_:_can=E2=80=99t_close_after_saving_project_o?= =?utf-8?q?n_NixOS_21.05?=
Date: Sat, 13 Nov 2021 08:52:29 +0000
Message-ID: <130347.c967851786@nixpkgs.nixlore.dev>
In-Reply-To: <130347@nixpkgs.nixlore.dev>
References: <130347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130347#issuecomment-967851786
X-GitHub-Login: jcagui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
My problem have been resolved by msackman on Discourse, there : 
[https://discourse.nixos.org/t/audacity-3-0-2-cant-close-after-saving-project/14046/2](url)

I finally added/adapted his solution  in my `/etc/nixos/configuration.nix` : 

```
environment.systemPackages = with pkgs; [

     (
       let
          sqlite = pkgs.sqlite.overrideAttrs (oldAttrs: {
          NIX_CFLAGS_COMPILE = oldAttrs.NIX_CFLAGS_COMPILE + " -DSQLITE_ENABLE_DBPAGE_VTAB";
          });
       in
         pkgs.audacity.override { inherit sqlite; }
     )
];
```
and it works.

I hope it will help
thanks
