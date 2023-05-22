From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2rtc: init at 1.5.0
Date: Mon, 22 May 2023 02:35:49 +0000
Message-ID: <216786.c1556430079@nixpkgs.nixlore.dev>
In-Reply-To: <216786@nixpkgs.nixlore.dev>
References: <216786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216786#issuecomment-1556430079
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a camera via DN42/ICVPN, that I could use for testing. The setup is very simple. Tested that the rtsp restreaming works with frigate.

![image](https://github.com/NixOS/nixpkgs/assets/131599/262223e4-776c-4f82-9420-9c17c63ef13c)

```nix
  services.go2rtc = {
    enable = true;
    settings = {
      streams = {
        "stmarkus" = [
          "rtsp://10.83.16.12/11"
        ];
      };
      rtsp.listen = ":8554";
      webrtc.listen = ":8555";
    };
  };
```
