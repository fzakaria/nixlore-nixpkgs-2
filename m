From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging Request] nextcloud-client-nautilus
Date: Thu, 07 Sep 2023 15:22:36 +0000
Message-ID: <187774.c1710347602@nixpkgs.nixlore.dev>
In-Reply-To: <187774@nixpkgs.nixlore.dev>
References: <187774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187774#issuecomment-1710347602
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get the Nextcloud integration working! The two lines mentioned in my last comment are not required (for me). But I had to change this:

```nix
  users.users.yoda = {
    packages = with pkgs; [
      # Nextcloud sync client
      nextcloud-client
       # Python bindings for Nautilus (GNOME Files) extension API.
      gnome.nautilus-python
    ];
  };
```

Into this:

```nix
  environment.systemPackages = with pkgs; [
    # Nextcloud sync client
    nextcloud-client
    # Python bindings for Nautilus (GNOME Files) extension API.
    gnome.nautilus-python
  ];
```
