From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shells installed via Nix are not included in `/etc/shells`
Date: Thu, 24 Jun 2021 12:45:20 +0000
Message-ID: <127924.c867607303@nixpkgs.nixlore.dev>
In-Reply-To: <127924@nixpkgs.nixlore.dev>
References: <127924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127924#issuecomment-867607303
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I did some quick tests to see when `fish` gets added to `/etc/shells`:

Simply creating a new user like I mentioned above doesn't do it:

```nix
users.users.romatthe = {
    description = "Robin Mattheussen";
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [ "wheel" "networkmanager" ];
};
```

Adding `fish` to the `systemPackages` is also doesn't do it.

```nix
environment.systemPackages = with pkgs; [
    fish
];
```

Enabling fish with home-manager also doesn't change `/etc/shells`:

```nix
# Home-manager
programs.fish.enable = true;
```

But either of these through regular NixOS system configuration DOES work.

```nix
  environment.shells = [ pkgs.fish ];
  # Or...
  programs.fish.enable = true;
```

I'm not entirely sure what to make of that. While my problem would have been fixed by not using home-manager, I do think it's still a bit confusing that simply setting `pkgs.fish` as your shell in the declarative user creation isn't enough to make it work properly.
