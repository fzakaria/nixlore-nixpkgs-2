From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: better compatibility with entreprise WiFi networks
Date: Sat, 04 Mar 2023 03:21:36 +0000
Message-ID: <219390.c1454356864@nixpkgs.nixlore.dev>
In-Reply-To: <219390@nixpkgs.nixlore.dev>
References: <219390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219390#issuecomment-1454356864
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we apply https://w1.fi/cgit/hostap/commit/?id=566ce69a8d0e64093309cbde80235aa522fbf84e so that people can set `allow_unsafe_renegotiation=1` themselves?

The unsafe renegotiation issue is a different issue than the one I was facing. Even if I allow unsafe renegotiation, I cannot connect to the network without the patch in this PR. The issues are similar but not same. 

If you want, I can add an additional patch to solve the unsafe renegotiation error too. But if we do that, I would recommend using the [patch from debian](https://sources.debian.org/patches/wpa/2:2.10-11/allow-legacy-renegotiation.patch/) instead of letting users unable to connect to networks. 
To find out why it does not connect, a user needs to run journalctl and find this line, which is not user friendly. 
`dic 12 13:39:12 absolut wpa_supplicant[1579]: OpenSSL: openssl_handshake - SSL_connect error:0A000152:SSL routines:unsafe legacy renegotiation disabled`

The issue that I was facing before the current PR is even worse as the error message is not explicit `Jan 28 12:20:50 nixos wpa_supplicant[14394]: OpenSSL: openssl_handshake - SSL_connect error:0A0C0103:SSL routines::internal error`
