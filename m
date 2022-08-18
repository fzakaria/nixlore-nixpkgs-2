From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome-shell/rt-scheduler: Failed to set RT scheduler: Operation not permitted
Date: Thu, 18 Aug 2022 18:55:51 +0000
Message-ID: <187296.c1219833218@nixpkgs.nixlore.dev>
In-Reply-To: <187296@nixpkgs.nixlore.dev>
References: <187296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187296#issuecomment-1219833218
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened the capture in Bustle and filtered results only to `org.freedesktop.RealtimeKit1` service, the error is clearly visible in the First few messages of the D-Bus communication:

![“Operation not permitted” response](https://user-images.githubusercontent.com/705123/185458484-a4cd2430-1c8b-477d-953b-2b063bb47f28.png)

The previous message is a reply to Polkit authorization request and if I am reading the [response format](https://www.freedesktop.org/software/polkit/docs/latest/eggdbus-interface-org.freedesktop.PolicyKit1.Authority.html#eggdbus-struct-AuthorizationResult) right, you should be authorized:

![Authorization response from Polkit](https://user-images.githubusercontent.com/705123/185463746-ecdb1333-115e-476e-ae3f-d5c9791f5617.png)

That means this line likely succeeded:

https://github.com/heftig/rtkit/blob/c295fa849f52b487be6433e69e08b46251950399/rtkit-daemon.c#L1308

So the error must come from

https://github.com/heftig/rtkit/blob/c295fa849f52b487be6433e69e08b46251950399/rtkit-daemon.c#L1313

Looking at the function, the `EPERM` error can come from any of these checks, except for the EBUSY one and the one that logs to journal (unless you see the “Failed to make thread 91525 RT” message):

https://github.com/heftig/rtkit/blob/c295fa849f52b487be6433e69e08b46251950399/rtkit-daemon.c#L723-L767

In Bustle, we can see that the `priority` passed to `MakeThreadRealtime` as the [second argument](https://github.com/heftig/rtkit/blob/c295fa849f52b487be6433e69e08b46251950399/org.freedesktop.RealtimeKit1.xml#L9) is `1`, which is less than [`max_realtime_priority`](https://github.com/heftig/rtkit/blob/c295fa849f52b487be6433e69e08b46251950399/rtkit-daemon.c#L98).

…

Maybe the simplest would be either patching the rtkit to log to syslog before each return so that we can distinguish it. Or maybe attach gdb to rtkit-daemon (but then we would need to be quick so that the D-Bus message does not time out).
