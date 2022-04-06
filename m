From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builder for '/nix/store/5j3l8lpk4s6l80bw9jip3x0pld1kgfj4-luv-1.43.0-0.drv' failed with exit code 1;
Date: Wed, 06 Apr 2022 21:08:51 +0000
Message-ID: <167573.c1090809635@nixpkgs.nixlore.dev>
In-Reply-To: <167573@nixpkgs.nixlore.dev>
References: <167573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167573#issuecomment-1090809635
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's tricky, home-manager expects the "unwrapped" version of neovim so it should be
   ```
   programs.neovim = {
    enable = true;
    withPython3 = true;
    package = pkgs.neovim-unwrapped;
  };
  ```
  but even better: dont specify the package if you are not sure.
