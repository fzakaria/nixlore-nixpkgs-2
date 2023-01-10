From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spyder IDE doesn't start
Date: Tue, 10 Jan 2023 21:55:43 +0000
Message-ID: <208567.c1377942975@nixpkgs.nixlore.dev>
In-Reply-To: <208567@nixpkgs.nixlore.dev>
References: <208567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208567#issuecomment-1377942975
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Screenshot_20230111_044615](https://user-images.githubusercontent.com/45872139/211669143-a449ea99-a1c2-4171-b8c1-7dbb396147f3.png)

i found double `.desktop` in `/nix/store/1339apxlb2wnhghq6z1dkk1l57k7cxhi-python3.10-spyder-5.4.0/share/applications/`, can you delete one of them?

remove this.
```
  desktopItem = makeDesktopItem {
    name = "Spyder";
    exec = "spyder";
    icon = "spyder";
    comment = "Scientific Python Development Environment";
    desktopName = "Spyder";
    genericName = "Python IDE";
    categories = [ "Development" "IDE" ];
  };
```
or
```
cp -r $desktopItem/share/applications/ $out/share
```
