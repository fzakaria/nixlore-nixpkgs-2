From: "bitspook" <bitspook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Wed, 09 Jun 2021 14:43:56 +0000
Message-ID: <124308.c857756862@nixpkgs.nixlore.dev>
In-Reply-To: <124308@nixpkgs.nixlore.dev>
References: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308#issuecomment-857756862
X-GitHub-Login: bitspook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dukc Your snippet helped me get steam running in my flakes based setup. Thank you!
Properly learning nix averted for yet another day. Hooray!

```nix
  environment.systemPackages = with pkgs; [
    (pkgs.steam.override { extraLibraries = pkgs: [ pkgs.pipewire ]; })
  ];
```
