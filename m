From: "alufers" <alufers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop (telegram desktop): calls don't work on latest unstable (crash)
Date: Mon, 28 Jun 2021 19:47:37 +0000
Message-ID: <126285.c869981279@nixpkgs.nixlore.dev>
In-Reply-To: <126285@nixpkgs.nixlore.dev>
References: <126285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-869981279
X-GitHub-Login: alufers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encounter the same issue when joining a chat, after applying the patch. I built from `nixos-unstable` (but replaced the telegram default.nix and tg_owt.nix with version 2.8.1), because `master` did not want to compile for me.

```
(webrtc_voice_engine.cc:519): NetEq handle reordered packets? 0
(basic_port_allocator.cc:907): Port[1e0a6970::0:0:local:Net[enp0s20f0u5u2u4:10.123.1.x/24:Unknown:id=1]]: Added port to allocator
(webrtc_voice_engine.cc:539): Experimental ns is enabled? 0
(webrtc_voice_engine.cc:590): NS set to 1
(webrtc_voice_engine.cc:594): Typing detection is enabled? 1
(audio_processing_impl.cc:658): Highpass filter activated: 0
(basic_port_allocator.cc:925): Port[1e0a6970::0:0:local:Net[enp0s20f0u5u2u4:10.123.1.x/24:Unknown:id=1]]: Gathered candidate: Cand[:2637783023:0:udp:2122063616:10.123.1.x:41745:local::0:fN3z:hey2wwVvaF1p24PIW901fzZV:1:50:0]
(basic_port_allocator.cc:958): Port[1e0a6970::0:0:local:Net[enp0s20f0u5u2u4:10.123.1.x/24:Unknown:id=1]]: Port ready.
(basic_port_allocator.cc:1069): Port[1e0a6970::0:0:local:Net[enp0s20f0u5u2u4:10.123.1.x/24:Unknown:id=1]]: Port completed gathering candidates.
(basic_port_allocator.cc:1474): AllocationSequence: No STUN server configured, skipping.
(basic_port_allocator.cc:1361): Net[wg0:10.21.37.x/32:Unknown:id=6]: Allocation Phase=Udp
(port.cc:186): Port[1bdb7040::1:0:local:Net[wg0:10.21.37.x/32:Unknown:id=6]]: Port created with network cost 50
[1]    231202 illegal hardware instruction (core dumped)  ./result/bin/telegram-desktop
```
