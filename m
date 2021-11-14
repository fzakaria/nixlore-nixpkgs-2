From: "okanua" <okanua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collision between nbclient and jupyter_client
Date: Sun, 14 Nov 2021 17:27:07 +0000
Message-ID: <145968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145968
X-GitHub-Login: okanua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Tried today to update my nixOS system, which was last updated on 27/10/2021. 

Now when trying to nixos-rebuild switch i get the following error:

> error: collision between `/nix/store/mbb2gp3xrg3ajfmkdd4jbnfjafgv227i-python3.9-nbclient-0.5.8/bin/jupyter-run' and `/nix/store/7cdci6lpmgh3x7407xrxy2bnabjd9sdp-python3.9-jupyter_client-7.0.6/bin/jupyter-run'

### Additional context

Using unstable.

relevant part of setup:

  home.packages = with pkgs; [
    (python3.withPackages (ps: with ps; [jupyter numpy pandas matplotlib]))
    ];

flake was updated as below:

• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/a4bf44345706231f9dd56f85757499af1e940847' (2021-10-27)
  → 'github:nixos/nixpkgs/2fa862644fc15ecb525eb8cd0a60276f1c340c7c' (2021-11-13)

@erictapen @aborsu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145968
