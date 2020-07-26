From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Compton: Init at 0.1_beta2
Date: Sun, 26 Jul 2020 11:45:13 +0000
Message-ID: <92268.c663977870@nixpkgs.nixlore.dev>
In-Reply-To: <92268@nixpkgs.nixlore.dev>
References: <92268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92268#issuecomment-663977870
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone interested in using a kawase-blur-activated version can simply use an overlay like this:
```nix
{
  nixpkgs.overlays = [
    # add dual kawase blur and rounded corners to picom
    (self: super: {
      picom = super.picom.overrideAttrs (old: {
        src = builtins.fetchTarball {
          url = "https://github.com/ibhagwan/picom/archive/82ecc90b51fa2489d26ef3f08abe1f06efcb53d8.tar.gz";
          sha256 = "0pk1711kd6qqjhghrc73ldjl0m82p53yiiz5acyxvaw55hvm558h";
        };
      });
    })
  ];
}
```
Sooner or later it will be merged to master anyway so I think we should stick with the mainline picom and probably close this PR?
