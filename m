From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring airscan (sane) stopped working
Date: Thu, 22 Dec 2022 15:06:45 +0000
Message-ID: <207262.c1362948789@nixpkgs.nixlore.dev>
In-Reply-To: <207262@nixpkgs.nixlore.dev>
References: <207262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207262#issuecomment-1362948789
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liketechnik: You can use this workaround for now:
```
  hardware.sane.extraBackends = [
    (pkgs.runCommand "local-sane-airscan.conf" {} ''
      mkdir -p "$out/etc/sane.d"
      cat >"$out/etc/sane.d/airscan.conf" << EOF
      [devices]
      Epson@Home = http://192.168.178.55:443/eSCL/, eSCL
      EOF
    '')
  ];
```
