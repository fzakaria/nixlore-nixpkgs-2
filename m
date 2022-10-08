From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphic Tablet VEIKK Linux Driver
Date: Sat, 08 Oct 2022 14:25:28 +0000
Message-ID: <90581.c1272331857@nixpkgs.nixlore.dev>
In-Reply-To: <90581@nixpkgs.nixlore.dev>
References: <90581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90581#issuecomment-1272331857
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, the `/nix/store` is read-only, you cannot change it yourself. You are on NixOs or on another os? If you are in NixOs then write the two files in the `/etc/nixos/` folder. Then, you should have a file `/etc/nixos/configuration.nix`: open that file. You should see something like
```
# some stuff
imports = [
  # some stuff
];
# some stuff
```
Change it into 
```
# some stuff
imports = [
  # some stuff
 ./veikk.nix
];
# some stuff
```
Save quit, and run `nixos-rebuild switch`. You should now have a new program installed called Vktablet. Just start it and play with it!
