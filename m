From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager fails to connect to enterprise network
Date: Tue, 13 Dec 2022 20:45:37 +0000
Message-ID: <193646.c1349667611@nixpkgs.nixlore.dev>
In-Reply-To: <193646@nixpkgs.nixlore.dev>
References: <193646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193646#issuecomment-1349667611
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the easiest way to solve it for now is just to override the openssl config manually as I https://github.com/NixOS/nixpkgs/issues/193646#issuecomment-1265284955.

Unfortunately it didn't work for me, it still kept TLSv1.0 disabled even with the custom OpenSSL version. (Maybe something in my config broke it) But THANKFULLY there is yet another solution. 

For those reading, please try @Myaats solution first, then mine:

  1.  Enable the ```iwd``` backend in NetworkManager:
  ```
  {
    ...
    networking.networkmanager.wifi.backend = "iwd";
    ...
  }
  ```
  
  2. Rebuild your nixOS install
  3. Then instead of using the GUI, create the file at /var/lib/iwd/```YOUR_SSID_HERE```.8021x
  3.1. PS: but before you do that please delete the old NetworkManager-based config as this won't work then
  4. Fill it with a sample config at https://wiki.archlinux.org/title/Iwd#EAP-PEAP (as an example)
  5. Try to connect to it with nmtui or any other NetworkManager tool
  6. If it doesn't work use ```sudo journalctl -u iwd.service``` for debugging
  
  Thank you and have a nice day.
