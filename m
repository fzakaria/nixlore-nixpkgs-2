From: "Marat-Gumerov" <Marat-Gumerov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: surfshark-vpn-gui
Date: Tue, 26 Nov 2024 10:55:44 +0000
Message-ID: <238907.c2500297717@nixpkgs.nixlore.dev>
In-Reply-To: <238907@nixpkgs.nixlore.dev>
References: <238907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238907#issuecomment-2500297717
X-GitHub-Login: Marat-Gumerov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use manual setup:
https://my.surfshark.com/vpn/manual-setup/main

I use only one or two locations. I think it is good enough. I also use browser extension when I want to activate vpn only for my browser.

1. Download ovpn file from the setup guide.
2. Rename the file (I prefer something like `Surfshark-Country-City.ovpn`)
3. Import using nmcli:
```nmcli connection import type openvpn file $PWD/Surfshark-Country-City.ovpn```
4. Add password to the nmconnection file:
```sudo vim /etc/NetworkManager/system-connections/Surfshark-Country-City.nmconnection```
    - Change vpn.password-flags to `0`
    - Add vpn.username (get it from the setup guide)
    - Add vpn-secrets.password

    Surfshark-Country-City.nmconnection```
    [vpn]
    ...
    password-flags=0
    username=<Your username from the setup guide>
    
    [vpn-secrets]
    password=<Your password from the setup guide>
    ```
5. Restart the NetworkManager service.
