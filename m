From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Mon, 05 Apr 2021 12:09:02 +0000
Message-ID: <105560.c813362191@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-813362191
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devhell: try this:
```
networking.wireless.networks.mynetwork.auth = ''
  key_mgmt=WPA-PSK FT-PSK
  psk="secret"
'';
networking.wireless.extraConfig = ''
  # scan when signal is low
  bgscan="simple:30:-70:3600"
'';
```
