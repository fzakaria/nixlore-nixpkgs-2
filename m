From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runescape
Date: Sat, 05 Oct 2024 18:44:21 +0000
Message-ID: <214152.c2395154594@nixpkgs.nixlore.dev>
In-Reply-To: <214152@nixpkgs.nixlore.dev>
References: <214152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214152#issuecomment-2395154594
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, trying to play runescape by adding it to `environment.systemPackages`, but on `nixos-23.11`, and not able to run `sudo nixos-rebuild switch` after that. Can paste the logs if needed.

@subcidr since this package depends on an insecure library, it's not recommended to use it. You can bypass this warning by putting this in your nixos config:
```nix
nixpkgs.config.permittedInsecurePackages = [
  "openssl-1.1.1w"
];
```

Also you might want to try the `runelite` package instead.
