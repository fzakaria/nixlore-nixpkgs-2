From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: backport support for OWE
Date: Sun, 31 Jan 2021 23:31:50 +0000
Message-ID: <111498.c770471645@nixpkgs.nixlore.dev>
In-Reply-To: <111498@nixpkgs.nixlore.dev>
References: <111498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111498#issuecomment-770471645
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably have some real-world testing. There are basically two scenarios

- open + OWE with transition mode
  - only the open bssid advertises itself with beacons
  - beacons contain transition IE that enables OWE-capable stations to automatically connect to the OWE vif.
- only OWE

Setting up OpenWrt with an open & OWE network and transition mode looks like this:

```
config wifi-iface 'client0_vlan130'
	option owe_transition_ssid 'owe_tm.darmstadt.freifunk.net'
	option network 'vlan130'
	option encryption 'none'
	option device 'radio0'
	option owe_transition_bssid 'ce:c7:b9:90:a7:82'
	option ifname 'client0_vlan130'
	option macaddr 'ce:c7:b9:90:a7:81'
	option ssid 'darmstadt.freifunk.net'
	option mode 'ap'

config wifi-iface 'owe0_vlan130'
	option owe_transition_ssid 'darmstadt.freifunk.net'
	option network 'vlan130'
	option encryption 'owe'
	option device 'radio0'
	option hidden '1'
	option ieee80211w '2'
	option owe_transition_bssid 'ce:c7:b9:90:a7:81'
	option ifname 'owe0_vlan130'
	option macaddr 'ce:c7:b9:90:a7:82'
	option ssid 'owe_tm.darmstadt.freifunk.net'
	option mode 'ap'

```
