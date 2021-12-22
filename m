From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant not able to associate with home wifi using default authProtocols list
Date: Wed, 22 Dec 2021 11:14:00 +0000
Message-ID: <151729.c999492516@nixpkgs.nixlore.dev>
In-Reply-To: <151729@nixpkgs.nixlore.dev>
References: <151729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151729#issuecomment-999492516
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need change the module for this: you can get the previous behavior with
```
  authProtocols = [ "WPA-PSK" "WPA-EAP" ];
```

About the authentication failure, can you tell me which protocols are advertised by your network?
Enable `userControlled.enable`, if not already, and run `wpa_cli scan_results | awk -F'[][]' '/mySSID/{print $2}'`.

If I had to guess, the network card doesn't support some feature (like 802.11w), but wpa_supplicant is not falling back to WPA-PSK.
