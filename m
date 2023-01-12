From: "nrbray" <nrbray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpg: DBG: chan_4 [pinentry to agent_genkey] <- ERR 67108949 No pinentry <GPG Agent>
Date: Thu, 12 Jan 2023 16:00:23 +0000
Message-ID: <210375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210375
X-GitHub-Login: nrbray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Continuation from @rnhmjoj in https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-768265701_

### Describe the bug

After following all comments and suggestions I am struggling here on a very basic 'new' local NixOS laptop - it seems pinentry-curses was invoked, but I got no chance to type anything, as it ran to error without delay.

I get the same error trying to add gpg onto a production https://gitlab.com/simple-nixos-mailserver/nixos-mailserver.

### Steps To Reproduce
```sh
[nrb@mintanin:~]$ gpg --homedir . --quick-gen-key hovno
About to create a key for:
    "hovno"

Continue? (Y/n) y

gpg: agent_genkey failed: No pinentry
Key generation failed: No pinentry

[nrb@mintanin:~]$ 
```
### Additional context

1. What's your NixOS configuration?
```nix
{
  nixpkgs.config.allowUnfree = true;
  services.pcscd.enable = true;
  programs.gnupg.agent = {
    enable = true;
    pinentryFlavor = "curses";
    enableSSHSupport = true;
  };
  environment.systemPackages = with pkgs; [
    gnupg  # same behavior with and without 
    pinentry-curses  # same error with and without, gives CLI with old version:  pinentry-curses (pinentry) 1.2.0-unknown Copyright (C) 2016 g10
  ];
}
```
2. What's in your `gpg-agent.conf`?
```
[nrb@mintanin:~]$ cat .gnupg/gpg-agent.conf                      
enable-ssh-support
disable-scdaemon
default-cache-ttl 21600
default-cache-ttl-ssh 21600
max-cache-ttl 21600
max-cache-ttl-ssh 21600
[nrb@mintanin:~]$ 
```
3. Are you using the systemd user service (with or without socket activation)? Provide the output of `systemctl --user status gpg-agent` if so.
```
● gpg-agent.service - GnuPG cryptographic agent and passphrase cache
     Loaded: loaded (/run/current-system/sw/share/systemd/user/gpg-agent.service; static)
    Drop-In: /nix/store/zswinncjmxqjp1gaw5lz7jh4pqca9rqq-user-units/gpg-agent.service.d
             └─overrides.conf
     Active: active (running) since Thu 2023-01-12 13:02:43 GMT; 2h 33min ago
TriggeredBy: ● gpg-agent.socket
             ● gpg-agent-extra.socket
             ● gpg-agent-ssh.socket
       Docs: man:gpg-agent(1)
   Main PID: 70763 (gpg-agent)
      Tasks: 5 (limit: 18850)
     Memory: 2.6M
        CPU: 439ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/gpg-agent.service
             ├─70763 /nix/store/pimp4iv30409m428djgkvanmmid553hi-gnupg-2.3.7/bin/gpg-agent --supervised --pinentry-program /nix/store/qman9qcv946xk45jvpcwxp9amqqshpvx-pinentry-1.2.0-curses/bin/pinent>
             └─70765 scdaemon --multi-server
```
4. Do the gpg sockets files exist? Check with `ls /run/user/$(id -u)/gnupg`
```
[nrb@mintanin:~]$ ls /run/user/$(id -u)/gnupg
d.pisx3d9ruh4ygwzicgmeb5rd  S.gpg-agent  S.gpg-agent.extra  S.gpg-agent.ssh  S.scdaemon
[nrb@mintanin:~]$ 
```
Debug salient:
```txt
gpg: DBG: chan_4   [pinentry     to agent_genkey]   <- OK Pleased to meet you, process 79060
gpg: DBG:          [                agent_genkey]      connection to the gpg-agent established
gpg: DBG: chan_4   [agent_genkey to     pinentry]   -> GETINFO version
gpg: DBG: chan_4   [pinentry     to agent_genkey]   <- D 2.3.7
gpg: DBG: chan_4   [agent_genkey to     pinentry]   -> GENKEY --timestamp=20230112T143318
gpg: DBG: chan_4   [pinentry     to agent_genkey]   <- S INQUIRE_MAXLEN 1024
gpg: DBG: chan_4   [pinentry     to agent_genkey]   <- INQUIRE KEYPARAM
gpg: DBG: chan_4   [agent_genkey to     pinentry]   -> D (genkey(ecc(curve 7:Ed25519)(flags eddsa comp)))
gpg: DBG: chan_4   [agent_genkey to     pinentry]   -> END
gpg: DBG: chan_4   [pinentry     to agent_genkey]   <- ERR 67108949 No pinentry <GPG Agent>
gpg:               [                agent_genkey]      failed: No pinentry
```
Debug full:
```txt
generator a better chance to gain enough entropy.
gpg: DBG: [no clock] keydb_release
gpg: DBG: chan_4 <- OK Pleased to meet you, process 74425
gpg: DBG: connection to the gpg-agent established
gpg: DBG: chan_4 -> RESET
gpg: DBG: chan_4 <- OK
gpg: DBG: chan_4 -> OPTION ttyname=/dev/pts/0
gpg: DBG: chan_4 <- OK
gpg: DBG: chan_4 -> OPTION ttytype=screen
gpg: DBG: chan_4 <- OK
gpg: DBG: chan_4 -> OPTION putenv=XDG_SESSION_TYPE=tty
gpg: DBG: chan_4 <- OK
gpg: DBG: chan_4 -> OPTION putenv=DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
gpg: DBG: chan_4 <- OK
gpg: DBG: chan_4 -> OPTION lc-ctype=en_GB.UTF-8
gpg: DBG: chan_4 <- OK
gpg: DBG: chan_4 -> OPTION lc-messages=en_GB.UTF-8
gpg: DBG: chan_4 <- OK
gpg: DBG: chan_4 -> GETINFO version
gpg: DBG: chan_4 <- D 2.3.7
gpg: DBG: chan_4 <- OK
gpg: DBG: chan_4 -> OPTION allow-pinentry-notify
gpg: DBG: chan_4 <- OK
gpg: DBG: chan_4 -> OPTION agent-awareness=2.1.0
gpg: DBG: chan_4 <- OK
gpg: DBG: chan_4 -> RESET
gpg: DBG: chan_4 <- OK
gpg: DBG: chan_4 -> GENKEY --timestamp=20230112T141532
gpg: DBG: chan_4 <- S INQUIRE_MAXLEN 1024
gpg: DBG: chan_4 <- INQUIRE KEYPARAM
gpg: DBG: chan_4 -> D (genkey(ecc(curve 7:Ed25519)(flags eddsa comp)))
gpg: DBG: chan_4 -> END
gpg: DBG: chan_4 <- ERR 67108949 No pinentry <GPG Agent>
gpg: agent_genkey failed: No pinentry
Key generation failed: No pinentry
```
### Notify, Help? Interested? Maintainers?

@matthewbauer @worldofpeace @flokli @fpletz @SuperSandro2000 @roberth @Izorkin

https://discourse.nixos.org/t/cant-get-gnupg-to-work-no-pinentry/15373/24?u=nrbray

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```sh
[nrb@mintanin:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.1528.54644f409ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"agenix, nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
[nrb@mintanin:~]$ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210375
