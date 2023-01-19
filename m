From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: use filtered nixpkgs source
Date: Thu, 19 Jan 2023 13:34:47 +0000
Message-ID: <204178.c1396984138@nixpkgs.nixlore.dev>
In-Reply-To: <204178@nixpkgs.nixlore.dev>
References: <204178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204178#issuecomment-1396984138
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier is there a way to get rid of duplicate `nixpkgs` content?. This still adds ~130 MB to the disk size.
```
du -h -d 1 /nix/store/9l5bdbrppbsns0jycw94sz5z730dkawx-source
57K     /nix/store/9l5bdbrppbsns0jycw94sz5z730dkawx-source/.github
805K    /nix/store/9l5bdbrppbsns0jycw94sz5z730dkawx-source/doc
543K    /nix/store/9l5bdbrppbsns0jycw94sz5z730dkawx-source/lib
581K    /nix/store/9l5bdbrppbsns0jycw94sz5z730dkawx-source/maintainers
14M     /nix/store/9l5bdbrppbsns0jycw94sz5z730dkawx-source/nixos
114M    /nix/store/9l5bdbrppbsns0jycw94sz5z730dkawx-source/pkgs
129M    /nix/store/9l5bdbrppbsns0jycw94sz5z730dkawx-source
```

```
du -h -d 1 /nix/store/mdad4p25lwq7r80nam4c3vxqc5nyn1wh-nixos-23.05.git.3e338996e03/nixos
57K     /nix/store/mdad4p25lwq7r80nam4c3vxqc5nyn1wh-nixos-23.05.git.3e338996e03/nixos/.github
805K    /nix/store/mdad4p25lwq7r80nam4c3vxqc5nyn1wh-nixos-23.05.git.3e338996e03/nixos/doc
543K    /nix/store/mdad4p25lwq7r80nam4c3vxqc5nyn1wh-nixos-23.05.git.3e338996e03/nixos/lib
581K    /nix/store/mdad4p25lwq7r80nam4c3vxqc5nyn1wh-nixos-23.05.git.3e338996e03/nixos/maintainers
14M     /nix/store/mdad4p25lwq7r80nam4c3vxqc5nyn1wh-nixos-23.05.git.3e338996e03/nixos/nixos
114M    /nix/store/mdad4p25lwq7r80nam4c3vxqc5nyn1wh-nixos-23.05.git.3e338996e03/nixos/pkgs
129M    /nix/store/mdad4p25lwq7r80nam4c3vxqc5nyn1wh-nixos-23.05.git.3e338996e03/nixos
```
