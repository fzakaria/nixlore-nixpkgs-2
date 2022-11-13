From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Games don't work with Steam Linux Runtime
Date: Sun, 13 Nov 2022 06:40:23 +0000
Message-ID: <140543.c1312651678@nixpkgs.nixlore.dev>
In-Reply-To: <140543@nixpkgs.nixlore.dev>
References: <140543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140543#issuecomment-1312651678
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benneti your problem seems to be something else. It's erroring out on missing libs. Please open a new issue if it still persists.

```
cat: /home/davidak/.local/share/Steam/ubuntu12_32/steam-runtime/version.txt: No such file or directory
```

Makes me believe this is an issue of the Steam state in your home dir, not our Steam derivation. This is something that can easily get fixed automagically by an update as @TredwellGit mentioned or by wiping the stateful Steam installation but we can't do anything for or against it on our side in Nixpkgs.

```
pressure-vessel-wrap[102760]: W: Found more than one possible libdrm data directory from provider
```

Is probably just a benign warning.
