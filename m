From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] updateGolangSysHook: init
Date: Thu, 03 Nov 2022 11:05:40 +0000
Message-ID: <199243.c1301939625@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243#issuecomment-1301939625
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markus1189 Basically the same reason as in #184919: `golang.org/x/sys` is too old to build on aarch64-darwin.

The patch for Go 1.16 is always adding

```nix
golang.org/x/sys v0.0.0-20220731174439-a90be440212d // indirect
```

in `go.mod` and

```nix
golang.org/x/sys v0.0.0-20220731174439-a90be440212d h1:Sv5ogFZatcgIMMtBSTTAgMYsicp25MXBubjXNDKwm80=
golang.org/x/sys v0.0.0-20220731174439-a90be440212d/go.mod h1:oPkhp1MJrh7nUepCBck5+mAzfO9JrbApNNgaTdGDITg=
```

in `go.sum`.

~However, the patch may not apply for Go 1.17, to which the upstream has migrated.~ I ~therefore~ apply the patch indifferently on all platforms to not cause the regression on updates.
