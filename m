From: "Yureien" <Yureien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `expressvpn` is not able to connect
Date: Sat, 27 May 2023 12:15:31 +0000
Message-ID: <210439.c1565383077@nixpkgs.nixlore.dev>
In-Reply-To: <210439@nixpkgs.nixlore.dev>
References: <210439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210439#issuecomment-1565383077
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avanderbergh The package uses a hack to modify the DNS entries, since expressvpn directly modifies the `/etc/resolv.conf` file on Linux. For now, while I am debugging this (might take some time, don't have access to a x86-64 PC with Nix installed at the moment), you can do this:

You have to remove lines 51-55 in the `nixpkgs/pkgs/applications/networking/expressvpn/default.nix` file, these ones:
https://github.com/NixOS/nixpkgs/blob/c0b553b619058a92aec8628a20695fc1f59b8c83/pkgs/applications/networking/expressvpn/default.nix#LL51-L55

```nix
      cp /host/etc/resolv.conf /etc/resolv.conf;
      while inotifywait /etc 2>/dev/null;
      do
        cp /etc/resolv.conf /host/etc/resolv.conf;
      done &
```

Keep in mind, though, that the DNS won't get updated.
