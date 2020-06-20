From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluez has a flaky test
Date: Sat, 20 Jun 2020 05:17:29 +0000
Message-ID: <91011.c646943164@nixpkgs.nixlore.dev>
In-Reply-To: <91011@nixpkgs.nixlore.dev>
References: <91011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91011#issuecomment-646943164
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce (which I have done successfully):

```
nix-shell -A bluez
cd /tmp
unpackPhase
cd bluez-*
configurePhase
buildPhase
checkPhase
while true; do ./unit/test-midi; done
```

I get 9 failures running it 1000 times (it's very quick).

I've seen 3 different failure modes, the first being the most common:

```
ALSA SysEx events to Raw BLE packets - run
Bail out! ERROR:unit/test-midi.c:286:compare_events: assertion failed (ev1->data.ext.len == ev2->data.ext.len): (5 == 4)
```

```
ALSA Seq events to Raw BLE packets - run
Bail out! ERROR:unit/test-midi.c:254:compare_events: assertion failed (ev1->type == ev2->type): (10 == 13)
```

```
Split ALSA SysEx events to raw BLE packets - run
Bail out! ERROR:unit/test-midi.c:286:compare_events: assertion failed (ev1->data.ext.len == ev2->data.ext.len): (1024 == 1023)
```
