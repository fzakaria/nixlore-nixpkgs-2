From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Sat, 31 Dec 2022 17:07:06 +0000
Message-ID: <180872.c1368253518@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-1368253518
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

finally got around to this, and wpa_supplicant doesn't build from git:
```
wpa_supplicant> installing
wpa_supplicant> install flags: SHELL=/nix/store/nfgpn9av331q7zi1dl6d5qpir60y513s-bash-5.1-p16/bin/bash install
wpa_supplicant> install -D wpa_supplicant /nix/store/7gi8kpc4xjpnf1dq24m6rd3v4s32q0gq-wpa_supplicant-2.10/sbin/wpa_supplicant
wpa_supplicant> install -D wpa_cli /nix/store/7gi8kpc4xjpnf1dq24m6rd3v4s32q0gq-wpa_supplicant-2.10/sbin/wpa_cli
wpa_supplicant> make -C ../src install
wpa_supplicant> for d in ap common crypto drivers eapol_auth eapol_supp eap_common eap_peer eap_server l2_packet p2p pae pasn radius rsn_supp tls utils wps fst; do [ -d $d ] && make -C $d install; done
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> Nothing to be made.
wpa_supplicant> install -D wpa_passphrase //nix/store/7gi8kpc4xjpnf1dq24m6rd3v4s32q0gq-wpa_supplicant-2.10/sbin/wpa_passphrase
wpa_supplicant> if ls eap_*.so >/dev/null 2>&1; then \
wpa_supplicant> 	install -d /nix/store/7gi8kpc4xjpnf1dq24m6rd3v4s32q0gq-wpa_supplicant-2.10/lib/wpa_supplicant && \
wpa_supplicant> 	cp *.so /nix/store/7gi8kpc4xjpnf1dq24m6rd3v4s32q0gq-wpa_supplicant-2.10/lib/wpa_supplicant \
wpa_supplicant> ; fi
wpa_supplicant> cp: missing destination file operand after '/nix/store/7gi8kpc4xjpnf1dq24m6rd3v4s32q0gq-wpa_supplicant-2.10/share/man/man5/'
wpa_supplicant> Try 'cp --help' for more information.
```

builds fine from release 2.10, but that's almost a year old.
