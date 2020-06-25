From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd-ssh: permissions for key are too open
Date: Thu, 25 Jun 2020 11:42:45 +0000
Message-ID: <91486.c649489134@nixpkgs.nixlore.dev>
In-Reply-To: <91486@nixpkgs.nixlore.dev>
References: <91486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91486#issuecomment-649489134
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried both string and path for the host keys config, so both:

```
  boot.initrd.network.ssh.hostKeys = [
    /etc/secrets/initrd/ssh_host_rsa_key
    /etc/secrets/initrd/ssh_host_ed25519_key
  ];
```

And 

```
  boot.initrd.network.ssh.hostKeys = [
    "/etc/secrets/initrd/ssh_host_rsa_key"
    "/etc/secrets/initrd/ssh_host_ed25519_key"
  ];
```

They all don't work for me, unfortunately.
