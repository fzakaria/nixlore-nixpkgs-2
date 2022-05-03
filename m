From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Tue, 03 May 2022 13:20:51 +0000
Message-ID: <169193.c1116090241@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1116090241
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For home-manager users, this should fix the issue the NixOS way:
```
config.home-manager.users.root.programs.git = {
  enable = true;
  extraConfig.safe.directory = "/path/to/your/nixos-config-flake";
}
```
