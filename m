From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver doesn't support multiple GPU setups
Date: Sat, 09 Jan 2021 15:26:43 +0000
Message-ID: <108018.c757315986@nixpkgs.nixlore.dev>
In-Reply-To: <108018@nixpkgs.nixlore.dev>
References: <108018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108018#issuecomment-757315986
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might take some creativity to coerce xorg.conf into nix attributes... but if you could it would be the basis for a great module.

Yeah, for the most part it doesn't look to hard:
```
Section "Screen"
        Identifier "dummy_screen"
        Device "dummy_card"
        Monitor "dummy_monitor"
        SubSection "Display"
        EndSubSection
EndSection
```
```nix
{
  services.xserver-new.settings = {
    Screen = {
      Identifier = "dummy_screen";
      Device = "dummy_card";
      Monitor = "dummy_monitor";
      Display = {
        SomeOption = "foo";
      };
    };
  };
}
```
But things like Options or Modelines looks like a pain:
```
Section "Monitor"
        Identifier "dummy_monitor"
        HorizSync 28.0-80.0
        VertRefresh 48.0-75.0
        Modeline "1920x1080" 172.80 1920 2040 2248 2576 1080 1081 1084 1118 # <-- ???
        Option "DPI" "96 x 96" # <-- ???
EndSection
```
