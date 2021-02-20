From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: revisit default enabled KexAlgorithms, MACs, Ciphers, and hostkeyalgorithms
Date: Sat, 20 Feb 2021 12:07:51 +0000
Message-ID: <113729.c782615694@nixpkgs.nixlore.dev>
In-Reply-To: <113729@nixpkgs.nixlore.dev>
References: <113729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113729#issuecomment-782615694
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current defaults (s. `nixos/modules/services/networking/ssh/sshd.nix`):
```
kexAlgorithms = [
  "curve25519-sha256"
  "curve25519-sha256@libssh.org"
  "diffie-hellman-group-exchange-sha256"
];
macs = [
  "hmac-sha2-512-etm@openssh.com"
  "hmac-sha2-256-etm@openssh.com"
  "umac-128-etm@openssh.com"
  "hmac-sha2-512"
  "hmac-sha2-256"
  "umac-128@openssh.com"
];
ciphers = [
  "chacha20-poly1305@openssh.com"
  "aes256-gcm@openssh.com"
  "aes128-gcm@openssh.com"
  "aes256-ctr"
  "aes192-ctr"
  "aes128-ctr"
];
hostKeys = [
  { type = "rsa"; bits = 4096; path = "/etc/ssh/ssh_host_rsa_key"; }
  { type = "ed25519"; path = "/etc/ssh/ssh_host_ed25519_key"; }
];
```

Tbh I was expecting that our defaults would be outdated but from a quick glance they look quite good/reasonable to me (personally I prefer modern/secure cryptography and I'm fine with sacrificing some compatibility for that).

Some other links that might be useful:
- https://infosec.mozilla.org/guidelines/openssh.html
- https://sshcheck.com/server/test.rebex.net/
- https://www.bsi.bund.de/SharedDocs/Downloads/EN/BSI/Publications/TechGuidelines/TG02102/BSI-TR-02102-4.pdf (2020-04-02 - Personally I don't like that they don't seem to even mention Ed25519, I guess they're following NIST here)
- https://www.keylength.com/ (not specific to SSH but might be useful regarding the algorithms and parameters)
