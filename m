From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyprecice: Remove import check
Date: Tue, 08 Mar 2022 13:36:56 +0000
Message-ID: <162659.c1061785386@nixpkgs.nixlore.dev>
In-Reply-To: <162659@nixpkgs.nixlore.dev>
References: <162659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162659#issuecomment-1061785386
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as statet in https://github.com/NixOS/nixpkgs/pull/162560#discussion_r818371715 running 
`eval "python3 -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ[\"pythonImportsCheck\"].split()))'"` results in importing modules that initialize MPI which fails without a network interface. So dropping it is the right choice.
