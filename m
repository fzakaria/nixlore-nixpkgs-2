From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Not_access_local_directory_(such_as_'/home/user/...')_in_th?= =?utf-8?q?e_runHook_such_as_=E2=80=9CpatchPhase=E2=80=9D=EF=BC=8C?= =?utf-8?q?=E2=80=9CinstallPhase=E2=80=9D_..._=3F?=
Date: Tue, 18 Aug 2020 10:51:08 +0000
Message-ID: <95656.c675408065@nixpkgs.nixlore.dev>
In-Reply-To: <95656@nixpkgs.nixlore.dev>
References: <95656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95656#issuecomment-675408065
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect your script is maybe not copied into the nix store properly, try:

```nix
''
  makeWrapper "${yourProgrameLoc + "/bin/${loName}.sh"}" ...
''
```

instead. This is just a guess it might be helpful if you could post your full nix expression.

Maybe a bit more readable:

```nix
let
  scriptPath = yourProgrameLoc + "/bin/${loName.sh}";
in ''
  makeWrapper "${scriptPath}" …
''
```

This will make a path *to* your script and convert it into a derivation and only copy itself into the nix store instead of the whole directory `${yourProgrameLoc}`. I suspect however that its not the issue here.
