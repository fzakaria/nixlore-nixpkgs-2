From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flit-scm: init at 1.7.0
Date: Wed, 26 Oct 2022 04:20:14 +0000
Message-ID: <197757.c1291475815@nixpkgs.nixlore.dev>
In-Reply-To: <197757@nixpkgs.nixlore.dev>
References: <197757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197757#issuecomment-1291475815
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ended up here searching for this package.

```bash
nix \          
shell \
--expr \
'(
  with builtins.getFlake "github:cpcloud/nixpks/9f8a55aee51d118f81fb66af3691b359a306d00b"; 
  with legacyPackages.x86_64-linux; 
  python3.withPackages (p: with p; [ flit-scm ])
)' \
--command \
python3 -c 'import flit_scm; print(flit_scm.__version__)'
```

Outputs:
```bash
0.1.dev1+g27ac37a.d19800102
```

### Some metadata about the system


```bash
nix \
run \  
nixpkgs#nix-info -- --markdown
```

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.53, NixOS, 22.11 (Raccoon), 22.11.20220715.65fae65`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
