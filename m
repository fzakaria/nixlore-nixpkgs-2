From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: reduce closure size
Date: Thu, 20 Mar 2025 11:01:19 +0000
Message-ID: <170460.c2739975437@nixpkgs.nixlore.dev>
In-Reply-To: <170460@nixpkgs.nixlore.dev>
References: <170460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170460#issuecomment-2739975437
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following minimum configuration is required for `sharesmb` to work:
```
  services.samba = {
    enable = true;
    settings = {
      global = {
        "usershare path" = "/var/lib/samba/usershares";
        "usershare max shares" = "100";
      };
    };
  };
```

Without enable and configure `samba` service, this error will occur:
```
sudo zfs set sharesmb=on zfstest/share
cannot share 'zfstest/share: system error': SMB share creation failed
```
