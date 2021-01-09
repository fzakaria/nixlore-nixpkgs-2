From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver doesn't support multiple GPU setups
Date: Sat, 09 Jan 2021 15:32:56 +0000
Message-ID: <108018.c757323563@nixpkgs.nixlore.dev>
In-Reply-To: <108018@nixpkgs.nixlore.dev>
References: <108018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108018#issuecomment-757323563
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien But in this case we would need to have a special case for Modeline and Options, so they would be blocks right? Not that I am complaining, your idea seems better than mine:

```nix
{
  services.xserver-new.settings = {
    Screen = {
      Identifier = "dummy_screen";
      HorizSync = "28.0-80.0";
      VertRefresh = "48.0-75.0";
      Modeline = [ "1920x1080" 172.80 1920 2040 2248 2576 1080 1081 1084 1118 ];
      Option = [ "DPI" "96 x 96" ];
    };
  };
}
```
