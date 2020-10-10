From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.google_cloud_dataproc: Fix package by adding missing dependencies
Date: Sat, 10 Oct 2020 23:25:56 +0000
Message-ID: <100138.c706625106@nixpkgs.nixlore.dev>
In-Reply-To: <100138@nixpkgs.nixlore.dev>
References: <100138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100138#issuecomment-706625106
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you add

```
  checkInputs = [ pytestCheckHook google_api_core ];
```

to `proto-plus` it will actually find and run the tests. At the moment it's just giving up and skipping them because it can't find any `unittest`-based ones.
