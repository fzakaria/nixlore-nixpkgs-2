From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extra-container: init at 0.8
Date: Thu, 30 Sep 2021 19:49:11 +0000
Message-ID: <102354.c931615407@nixpkgs.nixlore.dev>
In-Reply-To: <102354@nixpkgs.nixlore.dev>
References: <102354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102354#issuecomment-931615407
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test the NixOS module with:
```
cfg="{
  containers.tmp.config = {
    programs.extra-container.enable = true;
    nix.nixPath = [ \"nixpkgs=$(realpath $(nix-instantiate --eval -E '<nixpkgs>'))\" ];
  };
}"
cfg2='{ containers.tmp = {}; }'
extra-container shell --nixpkgs-path /path/to/nixpkgs -E "$cfg" --run c extra-container shell -E "$cfg2" --run echo success
```
This builds a container with `programs.extra-container` enabled and runs `extra-container` within this container.
