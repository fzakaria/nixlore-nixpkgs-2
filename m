From: "dannylin108" <dannylin108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: Add libsecret as run time dependency
Date: Sat, 23 Sep 2023 04:38:37 +0000
Message-ID: <248167.c1732209296@nixpkgs.nixlore.dev>
In-Reply-To: <248167@nixpkgs.nixlore.dev>
References: <248167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248167#issuecomment-1732209296
X-GitHub-Login: dannylin108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> I simply didn't expect that the commits could been have messed up for a 10 letter or so change...

I got it successfully using gnome-keyring with this patch. But can't do it with **Insiders**. It still complains, that OS keyring is not available. 

```nix
programs.vscode = {
    enable = true;
   
    package = (pkgs.vscode.override { isInsiders = true; }).overrideAttrs (oldAttrs: {
        src = (builtins.fetchTarball {
            url = "https://code.visualstudio.com/sha/download?build=insider&os=linux-x64";
            sha256 = "sha256:1725d4fzq1jnjx6ins3i6d770nyqnnjn8cdrk9gjnim2qfixhhz7";
            });
        runtimeDependencies = oldAttrs.runtimeDependencies ++ [ pkgs.libsecret ];
        version = "latest";

        buildInputs = oldAttrs.buildInputs ++ [ pkgs.krb5 ];
    });
```
