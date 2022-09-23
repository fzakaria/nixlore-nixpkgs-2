From: "Baitinq" <Baitinq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: users.user."user".openssh.authorizedKeys.keys doesnt have expected behaviour
Date: Fri, 23 Sep 2022 19:37:25 +0000
Message-ID: <192598.c1256603297@nixpkgs.nixlore.dev>
In-Reply-To: <192598@nixpkgs.nixlore.dev>
References: <192598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192598#issuecomment-1256603297
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu Im using home-manager for my ssh client configuration, but that shouldnt have anything to do with the server right?

This is my sshd_config content:
```
UsePAM yes

Banner none

AddressFamily any
Port 22


ListenAddress 0.0.0.0:2222


XAuthLocation /nix/store/xkrlfvm3fd3nn5np8j54z1d6rfgrcb12-xauth-1.1/bin/xauth


X11Forwarding no

Subsystem sftp /nix/store/6761i1m2w357mxx3p78h532w98lw989f-openssh-9.0p1/libexec/sftp-server


PermitRootLogin prohibit-password
GatewayPorts no
PasswordAuthentication yes
KbdInteractiveAuthentication yes

PrintMotd no # handled by pam_motd

AuthorizedKeysFile %h/.ssh/authorized_keys %h/.ssh/authorized_keys2 /etc/ssh/authorized_keys.d/%u


HostKey /etc/ssh/ssh_host_rsa_key
HostKey /etc/ssh/ssh_host_ed25519_key


KexAlgorithms sntrup761x25519-sha512@openssh.com,curve25519-sha256,curve25519-sha256@libssh.org,diffie-hellman-group-exchange-sha256
Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,umac-128-etm@openssh.com,hmac-sha2-512,hmac-sha2-256,umac-128@openssh.com

LogLevel INFO

UseDNS no
```

An this are the ssh relevant parts of my config:
```
services.openssh = {
      enable = true;
      passwordAuthentication = true;
      kbdInteractiveAuthentication = true;
      listenAddresses = [{
        addr = "0.0.0.0";
        port = 2222;
      }];
    };

 programs.ssh = {
      enableAskPassword = false;
      forwardX11 = true;
    };
```
