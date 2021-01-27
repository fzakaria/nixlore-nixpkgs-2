From: "ashutoshmjain" <ashutoshmjain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Signal-cli java errors on receive
Date: Wed, 27 Jan 2021 21:24:46 +0000
Message-ID: <110961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110961
X-GitHub-Login: ashutoshmjain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Signal-cli give Java errors when I try to receive . 

```
[amj@dello:~]$ signal-cli -u xxxxxxxxxxxx receive
Exception in thread "main" java.lang.NullPointerException
	at org.whispersystems.signalservice.api.push.SignalServiceAddress.matches(SignalServiceAddress.java:87)
	at org.asamk.signal.storage.contacts.JsonContactsStore.getContact(JsonContactsStore.java:29)
	at org.asamk.signal.manager.Manager.handleSignalServiceDataMessage(Manager.java:1290)
	at org.asamk.signal.manager.Manager.handleMessage(Manager.java:1516)
	at org.asamk.signal.manager.Manager.retryFailedReceivedMessage(Manager.java:1386)
	at org.asamk.signal.manager.Manager.retryFailedReceivedMessages(Manager.java:1361)
	at org.asamk.signal.manager.Manager.receiveMessages(Manager.java:1398)
	at org.asamk.signal.commands.ReceiveCommand.handleCommand(ReceiveCommand.java:160)
	at org.asamk.signal.Main.handleCommands(Main.java:181)
	at org.asamk.signal.Main.handleCommands(Main.java:132)
	at org.asamk.signal.Main.main(Main.java:64)
```

I can send messages and all other commands seems to be working fine.  Signal app for the same number is working fine on iOS for me.  I am using Signal-cli as an added device .


### Steps to reproduce

`signal-cli -u USERNAME receive

## Technical details

[amj@dello:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/dwx0d22ifjrkxcbxvv0mp3h1rh24fj62-bash-interactive-4.4-p23-dev
copying path '/nix/store/dwx0d22ifjrkxcbxvv0mp3h1rh24fj62-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"i686-linux"`
 - host os: `Linux 5.4.78, NixOS, 20.09.2016.19db3e5ea27 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2016.19db3e5ea27"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110961
