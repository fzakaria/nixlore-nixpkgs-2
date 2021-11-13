From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: remove fallocate and use dd as the main swap creation method
Date: Sat, 13 Nov 2021 15:19:37 +0000
Message-ID: <145758.c968084685@nixpkgs.nixlore.dev>
In-Reply-To: <145758@nixpkgs.nixlore.dev>
References: <145758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145758#issuecomment-968084685
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i should probably remove this
```
if [ "${toString sw.size}" -lt "$currentSize" ]; then
  truncate --size "${toString sw.size}M" "${sw.device}"
fi
```

because the file is already recreated if its not the configured size
```
if [ "${toString sw.size}" != "$currentSize" ]; then
  dd if=/dev/zero of="${sw.device}" bs=1M count=${toString sw.size}
```

done
