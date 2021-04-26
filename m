From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jitsi-meet: 1.0.4628 -> 1.0.4938
Date: Mon, 26 Apr 2021 21:19:22 +0000
Message-ID: <120583.c827153755@nixpkgs.nixlore.dev>
In-Reply-To: <120583@nixpkgs.nixlore.dev>
References: <120583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120583#issuecomment-827153755
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixos test hangs at `journalctl -b -u jicofo -o cat | grep -q 'connected .JID: focus@auth.server'` and on my real server I get this:
>
> ```
> Apr 25 18:37:54 hallow prosody[13145]: focus.jitsi.kern.pm:component: Component not connected, bouncing error for: <iq from='oqz91punnu4uib_b@jitsi.kern.pm/5XwWiAVf' type='set' to='focus.jitsi.kern.pm' id='7f403d62-3d23-45f9-91f6-b70df7cba5c0:sendIQ'>
> ```
In terms of the NixOS test, it looks like some of the log messages we look for seem to have changed (https://github.com/jitsi/jicofo/blob/stable/jitsi-meet_5390/src/main/java/org/jitsi/impl/protocol/xmpp/XmppProtocolProvider.java#L266 --> https://github.com/jitsi/jicofo/blob/stable/jitsi-meet_5765/src/main/java/org/jitsi/impl/protocol/xmpp/XmppProviderImpl.java#L205)

Interestingly in the test connection.getUser() == null... hrm.
