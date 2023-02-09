From: "hyphenrf" <hyphenrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Thu, 09 Feb 2023 23:00:33 +0000
Message-ID: <204005.c1424951851@nixpkgs.nixlore.dev>
In-Reply-To: <204005@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#issuecomment-1424951851
X-GitHub-Login: hyphenrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run it through a shell, so scheme handlers (expectedly) did not work for me, but the firewall problem was present no matter the way I installed it (shell or switch). I'm not sure about firefox redirection, saw the warning message about it being blocked in the console.

Edit: I don't do anything firewall related in my networking config, I needed to override `firewall.enable` temporarily though.
```nix
{
  # ...
  networking = {
    hostName = "...";
    networkmanager.enable = true;
    wireless.enable = lib.mkForce false;  # wpa_supplicant

    useDHCP = false;
    interfaces."...".useDHCP = true;
  };
  # ...
}
```
