From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handbrake: Cannot load libnvidia-encode.so.1
Date: Tue, 28 Jan 2025 20:33:27 +0000
Message-ID: <244934.c2620000846@nixpkgs.nixlore.dev>
In-Reply-To: <244934@nixpkgs.nixlore.dev>
References: <244934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244934#issuecomment-2620000846
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've decided against using NVENC for my current use case (ripping DVDs), but I thought I should mention - I found a way to get NVENC working with handbrake from nixpkgs. It turns out that for whatever reason, the `LD_LIBRARY_PATH` isn't getting set correctly, so it can't find the library which does actually exist at `/run/opengl-driver/lib`. Using `LD_LIBRARY_PATH=/run/opengl-driver/lib:$LD_LIBRARY_PATH handbrake` works, though there's probably a way to add the library directly.
Until a fix gets built in to nixpkgs, something like the following should work:
```nix
environment.systemPackages = with pkgs; [
  (writeShellApplication "handbrake" ''
    LD_LIBRARY_PATH=/run/opengl-driver/lib:$LD_LIBRARY_PATH ${lib.getExe pkgs.handbrake} "$@"
  '')
];
```
