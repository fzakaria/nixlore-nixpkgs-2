From: "marmolak" <marmolak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade service doesn't start
Date: Thu, 27 Jul 2023 10:21:02 +0000
Message-ID: <245522.c1653328714@nixpkgs.nixlore.dev>
In-Reply-To: <245522@nixpkgs.nixlore.dev>
References: <245522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245522#issuecomment-1653328714
X-GitHub-Login: marmolak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some research about flakes, it seems that:

```
  system.autoUpgrade = {
    enable = true;
    flake = "/etc/nixos/#machine_name";
    flags = [
      "--update-input"
      "nixpkgs"
      "--commit-lock-file"
    ];
  };

```

is magic sauce needed to make update service happy.

Is here some documentation or how to? I wasn't able to find any for update service topic.
