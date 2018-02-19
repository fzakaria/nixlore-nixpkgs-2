From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to manually replicate/reproduce/obtain the sha256 hash specified in Nix with fetchgit or fetchFromGitHub?
Date: Mon, 19 Feb 2018 07:54:48 +0000
Message-ID: <191128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191128
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At https://nixos.org/nixpkgs/manual/ we see this example:

    src = fetchgit {
      url = "git://github.com/NixOS/nix.git";
      rev = "1f795f9f44607cc5bec70d1300150bfefcef2aae";
      sha256 = "1cw5fszffl5pkpa6s6wjnkiv6lm5k618s32sp60kvmvpy7a2v9kg";
    }
    
    src = fetchgit {
      url = "https://github.com/NixOS/nix.git";
      rev = "1f795f9f44607cc5bec70d1300150bfefcef2aae";
      sha256 = "1cw5fszffl5pkpa6s6wjnkiv6lm5k618s32sp60kvmvpy7a2v9kg";
    }
    
    src = fetchFromGitHub {
      owner = "NixOS";
      repo = "nix";
      rev = "1f795f9f44607cc5bec70d1300150bfefcef2aae";
      sha256 = "04yri911rj9j19qqqn6m82266fl05pz98inasni0vxr1cf1gdgv9";
    }

How do I obtain these hashes myself? I tried the commands

    $ nix-prefetch-url https://github.com/NixOS/nix/archive/1f795f9f44607cc5bec70d1300150bfefcef2aae.tar.gz
    downloading ‘https://github.com/NixOS/nix/archive/1f795f9f44607cc5bec70d1300150bfefcef2aae.tar.gz’... [13/589 KiB, 3.3 KiB/s]
    path is ‘/nix/store/4hrp5jv1rv51lcwf097hbcjjksnwpwi6-1f795f9f44607cc5bec70d1300150bfefcef2aae.tar.gz’
    1311maadkx2xq2ll9apfsyjq5gy5q874z4db7l2riz7vqpx1bxhs
    
    $ nix-prefetch-url https://github.com/NixOS/nix/archive/1f795f9f44607cc5bec70d1300150bfefcef2aae.zip
    downloading ‘https://github.com/NixOS/nix/archive/1f795f9f44607cc5bec70d1300150bfefcef2aae.zip’... [306/835 KiB, 146.0 KiB/s]
    path is ‘/nix/store/gy1zkg71mrlpf5lh8ypl1kg8d2ps6m05-1f795f9f44607cc5bec70d1300150bfefcef2aae.zip’
    1b3vnxfpidwpmgh9dlpmhvrrkkgn3a0r56bv175y6hzfhnx4s5kn

but as you can see, both hashes are completely different from any of the above two.

So how do I actually replicate/reproduce/obtain the sha256 hash specified in Nix with fetchgit or fetchFromGitHub?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191128
