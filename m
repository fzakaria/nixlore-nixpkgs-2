From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sagemaker: add pandas for analytical feature
Date: Tue, 23 Feb 2021 16:20:34 +0000
Message-ID: <113978.c784322620@nixpkgs.nixlore.dev>
In-Reply-To: <113978@nixpkgs.nixlore.dev>
References: <113978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113978#issuecomment-784322620
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh The binary that is being wrapped needs it and some of the imports.

@SuperSandro2000 Maybe we can add this to ensure the binary works

```
  postFixup = ''
    [ "$($out/bin/sagemaker-upgrade-v2 --help 2>&1 | grep -cim1 'pandas failed to import')" -eq "0" ]
  '';
```
And add `"sagemaker.lineage.visualizer"` to `pythonImportsCheck` (it will fail without pandas)
