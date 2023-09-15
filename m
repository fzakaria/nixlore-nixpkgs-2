From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Responder: can't get SMB related events
Date: Fri, 15 Sep 2023 11:59:01 +0000
Message-ID: <255281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255281
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Samba authentification doesn't get captured while using git version works as it should be. Samba related events just doesn't appear in console

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p responder`
2. `responder -I eth0`
3. Try to open in Windows Samba share 

Steps to reproduce the WORKING behavior:
1. `git clone https://github.com/lgandx/Responder; cd responder`
2. `nix-shell -p python311Packages.netifaces`
3. `python ./Responder.py -I eth0`
4. Try to open in Windows Samba share 

### Expected behavior
A clear and concise description of what you expected to happen.
```
➤ sudo responder -I tun0
[sudo] password for casual:
                                         __
  .----.-----.-----.-----.-----.-----.--|  |.-----.----.
  |   _|  -__|__ --|  _  |  _  |     |  _  ||  -__|   _|
  |__| |_____|_____|   __|_____|__|__|_____||_____|__|
                   |__|

           NBT-NS, LLMNR & MDNS Responder 3.1.3.0

  To support this project:
  Patreon -> https://www.patreon.com/PythonResponder
  Paypal  -> https://paypal.me/PythonResponder

  Author: Laurent Gaffie (laurent.gaffie@gmail.com)
  To kill this script hit CTRL-C


[+] Poisoners:
    LLMNR                      [ON]
    NBT-NS                     [ON]
    MDNS                       [ON]
    DNS                        [ON]
    DHCP                       [OFF]

[+] Servers:
    HTTP server                [ON]
    HTTPS server               [ON]
    WPAD proxy                 [OFF]
    Auth proxy                 [OFF]
    SMB server                 [ON]
    Kerberos server            [ON]
    SQL server                 [ON]
    FTP server                 [ON]
    IMAP server                [ON]
    POP3 server                [ON]
    SMTP server                [ON]
    DNS server                 [ON]
    LDAP server                [ON]
    RDP server                 [ON]
    DCE-RPC server             [ON]
    WinRM server               [ON]

[+] HTTP Options:
    Always serving EXE         [OFF]
    Serving EXE                [OFF]
    Serving HTML               [OFF]
    Upstream Proxy             [OFF]

[+] Poisoning Options:
    Analyze Mode               [OFF]
    Force WPAD auth            [OFF]
    Force Basic Auth           [OFF]
    Force LM downgrade         [OFF]
    Force ESS downgrade        [OFF]

[+] Generic Options:
    Responder NIC              [tun0]
    Responder IP               [10.10.15.39]
    Responder IPv6             [dead:beef:2::1125]
    Challenge set              [random]
    Don't Respond To Names     ['ISATAP']

[+] Current Session Variables:
    Responder Machine Name     [WIN-UEZ7FENPZKY]
    Responder Domain Name      [WZFQ.LOCAL]
    Responder DCE-RPC Port     [45290]

[+] Listening for events...

[!] Error starting SSL server on port 443, check permissions or other servers running.
[!] Error starting SSL server on port 5986, check permissions or other servers running.

```

After trying to open SMB share should appear something like this:
```
[SMB] NTLMv2-SSP Client   : 10.129.19.184
[SMB] NTLMv2-SSP Username : RESPONDER\Administrator
[SMB] NTLMv2-SSP Hash     : Administrator::RESPONDER:5d64ccf8db37ff6c:72DE5F7B8D26074D8BE3A74879530F21:010100000000000000B436B6DCE7D901CB31B4E99680A1770000000002000800460058004B00440001001E00570049004E002D00470054005900330037005800310035004F004100540004003400570049004E002D00470054005900330037005800310035004F00410054002E00460058004B0044002E004C004F00430041004C0003001400460058004B0044002E004C004F00430041004C0005001400460058004B0044002E004C004F00430041004C000700080000B436B6DCE7D901060004000200000008003000300000000000000001000000002000003220F5E4A1C2ED87981D863BB06DDBD9A9E78F553E5D6A85593F93B0D27D706F0A001000000000000000000000000000000000000900200063006900660073002F00310030002E00310030002E00310035002E00330039000000000000000000
```
but from nixpkgs version it never happens 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.2-zen1, NixOS, 23.11 (Tapir), 23.11.20230908.db9208a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-23.05, nixpkgs"`
 - channels(casual): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255281
