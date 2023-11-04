From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jitsi-meet: updated prosody, support secure domain setup and Excalidraw whiteboards
Date: Sat, 04 Nov 2023 00:48:05 +0000
Message-ID: <227588.c1793274931@nixpkgs.nixlore.dev>
In-Reply-To: <227588@nixpkgs.nixlore.dev>
References: <227588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227588#issuecomment-1793274931
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests sound nice, but I think this can be saved for later work. I can confirm the auth does work

The logs I mentioned look like below and are streamed at a couple of lines a second:
```
Nov 04 00:32:52 yyyy prosody[2526]: c2s2304d390: Sending[c2s]: <presence to='focus@auth.meet.xxxxxxxx.net/focus' xml:lang='en-DK' from='jvbbrewery@internal.auth.meet.xxxxxxxx.net/yyyy-xxxxxxxx-net'>
Nov 04 00:32:52 yyyy prosody[2526]: c2s22fea650: Sending[c2s]: <presence to='jvb@auth.meet.xxxxxxxx.net/hk2tv0itWgSL' xml:lang='en-DK' from='jvbbrewery@internal.auth.meet.xxxxxxxx.net/yyyy-xxxxxxxx-net'>
Nov 04 00:32:54 yyyy prosody[2526]: c2s2304d390: Received[c2s]: <iq to='jvbbrewery@internal.auth.meet.xxxxxxxx.net/yyyy-xxxxxxxx-net' xml:lang='en-DK' id='IBCMS-42687' type='get'>
Nov 04 00:32:54 yyyy prosody[2526]: internal.auth.meet.xxxxxxxx.net:muc: focus@auth.meet.xxxxxxxx.net/focus sent private iq stanza to jvbbrewery@internal.auth.meet.xxxxxxxx.net/xxxxxx-xxxxxxxx-net (jvb@auth.meet.xxxxxxxx.net/hk2tv0it>
Nov 04 00:32:54 yyyy prosody[2526]: c2s22fea650: Sending[c2s]: <iq type='get' from='jvbbrewery@internal.auth.meet.xxxxxxxx.net/focus' xml:lang='en-DK' id='xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx>
Nov 04 00:32:54 yyyy prosody[2526]: c2s22fea650: Received[c2s]: <iq to='jvbbrewery@internal.auth.meet.xxxxxxxx.net/focus' xml:lang='en-DK' id='XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX' type='re>
Nov 04 00:32:54 yyyy prosody[2526]: internal.auth.meet.xxxxxxxx.net:muc: jvb@auth.meet.xxxxxxxx.net/hk2tv0itWgSL sent private iq stanza to jvbbrewery@internal.auth.meet.xxxxxxxx.net/focus (focus@auth.meet.xxxxxxxx.net/focus)
Nov 04 00:32:54 yyyy prosody[2526]: c2s2304d390: Sending[c2s]: <iq type='result' from='jvbbrewery@internal.auth.meet.xxxxxxxx.net/yyyy-xxxxxxxx-net' xml:lang='en-DK' id='XXXXX-XXXXX' to='focus@auth.meet.xxxxxxxx.net/focus'>
Nov 04 00:32:57 yyyy prosody[2526]: c2s22fea650: Received[c2s]: <presence to='jvbbrewery@internal.auth.meet.xxxxxxxx.net/yyyy-xxxxxxxx-net' xml:lang='en-DK'>
Nov 04 00:32:57 yyyy prosody[2526]: internal.auth.meet.xxxxxxxx.net:muc: presence update for jvbbrewery@internal.auth.meet.xxxxxxxx.net/yyyy-xxxxxxxx-net from session jvb@auth.meet.xxxxxxxx.net/hk2tv0itWgSL
Nov 04 00:32:57 yyyy prosody[2526]: c2s2304d390: Sending[c2s]: <presence to='focus@auth.meet.xxxxxxxx.net/focus' xml:lang='en-DK' from='jvbbrewery@internal.auth.meet.xxxxxxxx.net/yyyy-xxxxxxxx-net'>
Nov 04 00:32:57 yyyy prosody[2526]: c2s22fea650: Sending[c2s]: <presence to='jvb@auth.meet.xxxxxxxx.net/hk2tv0itWgSL' xml:lang='en-DK' from='jvbbrewery@internal.auth.meet.xxxxxxxx.net/yyyy-xxxxxxxx-net'>
Nov 04 00:33:02 yyyy prosody[2526]: c2s22fea650: Received[c2s]: <presence to='jvbbrewery@internal.auth.meet.xxxxxxxx.net/yyyy-xxxxxxxx-net' xml:lang='en-DK'>
Nov 04 00:33:02 yyyy prosody[2526]: internal.auth.meet.xxxxxxxx.net:muc: presence update for jvbbrewery@internal.auth.meet.xxxxxxxx.net/yyyy-xxxxxxxx-net from session jvb@auth.meet.xxxxxxxx.net/hk2tv0itWgSL
Nov 04 00:33:02 yyyy prosody[2526]: c2s2304d390: Sending[c2s]: <presence to='focus@auth.meet.xxxxxxxx.net/focus' xml:lang='en-DK' from='jvbbrewery@internal.auth.meet.xxxxxxxx.net/yyyy-xxxxxxxx-net'>
Nov 04 00:33:02 yyyy prosody[2526]: c2s22fea650: Sending[c2s]: <presence to='jvb@auth.meet.xxxxxxxx.net/hk2tv0itWgSL' xml:lang='en-DK' from='jvbbrewery@internal.auth.meet.xxxxxxxx.net/yyyy-xxxxxxxx-net'>


```
