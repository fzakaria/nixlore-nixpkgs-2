From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: Specify connection parameters for configuration validation
Date: Wed, 27 Sep 2023 18:01:02 +0000
Message-ID: <256090.c1737849110@nixpkgs.nixlore.dev>
In-Reply-To: <256090@nixpkgs.nixlore.dev>
References: <256090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256090#issuecomment-1737849110
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, I keep on getting
```
error: builder for '/nix/store/c6pbpw5hjkjgipmarwyic9zyqr1xaix5-check-sshd-config.drv' failed with exit code 1;
       last 1 log lines:
       > Invalid test mode specification -f
       For full logs, run 'nix log /nix/store/c6pbpw5hjkjgipmarwyic9zyqr1xaix5-check-sshd-config.drv'
```

it seems related to this PR.
here is my ssh config.
```
{
  enable = true;
  controlMaster = "auto";
  controlPath = "~/.ssh/control/%r@%h:%p";
  controlPersist = "5m";
  compression = true;
  matchBlocks = {
    "bee" = {
      hostname = "142.170.43.99";
      # hostname = "192.168.2.10";
      user = "yt";
    };
    "hetz" = {
      hostname = "116.202.222.51";
      user = "yt";
    };
  };
  matchBlocks."*" = {
    extraOptions = {
      Protocol = "2";

      # also this stuff
      TCPKeepAlive = "yes";
      ServerAliveInterval = "20";
      ServerAliveCountMax = "10";

      # stop bugging me about a new host
      StrictHostKeyChecking = "no";

      # run gui programs on local
      ForwardX11 = "yes";
      UseRoaming = "no";
      KexAlgorithms =
        "curve25519-sha256@libssh.org,diffie-hellman-group-exchange-sha256";
      HostKeyAlgorithms =
        "ssh-ed25519-cert-v01@openssh.com,ssh-rsa-cert-v01@openssh.com,ssh-ed25519,ssh-rsa";
      Ciphers =
        "chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr";
      PubkeyAuthentication = "yes";
      MACs =
        "hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,umac-128-etm@openssh.com,hmac-sha2-512,hmac-sha2-256,umac-128@openssh.com";
      PasswordAuthentication = "no";
      ChallengeResponseAuthentication = "no";
      # UseKeychain = "yes";
      AddKeysToAgent = "yes";
      identityFile = "~/.ssh/id_ed25519";
      ForwardAgent = "yes"; # enables use of local ssh agent (e.g. for github)
    };
  };
}
```

maybe this is my fault, I'm happy to change whatever is needed.
