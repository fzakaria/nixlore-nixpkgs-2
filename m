From: "dkwo" <dkwo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Sun, 24 Sep 2023 23:13:59 +0000
Message-ID: <180872.c1732693606@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-1732693606
X-GitHub-Login: dkwo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 I tried your two patches (on void linux, on top of wpa_supplicant 2.10): I do get the error
```
wpa_supplicant[1815]: Line 34: failed to parse sae_password '[KEY DATA REMOVED]'.
wpa_supplicant[1815]: Line 34: failed to parse sae_password 'ext:pwd_cia'.
wpa_supplicant[1815]: Line 36: failed to parse network block.
wpa_supplicant[1815]: Failed to read or parse configuration
```
my config file contains
```
network={
	ssid="some-ssid"
	key_mgmt=SAE
	ieee80211w=2
	sae_password=ext:pwd_cia
```
and the file has a line `pwd_cia=the actual password without any quotations etc`. Do you think I'm missing some quotations or similar, or maybe certain characters in the password do not work with this method, or else?
