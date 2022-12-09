From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews: Crashes in GNOME
Date: Fri, 09 Dec 2022 15:44:09 +0000
Message-ID: <140853.c1344461521@nixpkgs.nixlore.dev>
In-Reply-To: <140853@nixpkgs.nixlore.dev>
References: <140853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140853#issuecomment-1344461521
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I would expect it to be fixed by https://github.com/NixOS/nixpkgs/pull/190960.

Try installing debug symbols:

```nix
{ pkgs, ... }:
let
  evolution-ews = pkgs.evolution-ews.overrideAttrs (attrs: {
    separateDebugInfo = true;
  });
in
{
  environment.enableDebugInfo = true;
  environment.systemPackages = [
    gdb
    # Install debug symbols
    evolution-ews
  ];
  programs.evolution.plugins = [
    evolution-ews
  ];
}
```

Then you should get a stack trace if you enter `bt` into `coredumpctl gdb` after the crash. That should point you to appropriate place in [evolution-ews source code](https://gitlab.gnome.org/GNOME/evolution-ews).

Maybe there is still some settings use that the [auto-generated patch](https://github.com/NixOS/nixpkgs/blob/26e9ac3828eaf58015c05714e6f0387e98141fe7/pkgs/applications/networking/mailreaders/evolution/evolution-ews/hardcode-gsettings.patch) does not cover.
