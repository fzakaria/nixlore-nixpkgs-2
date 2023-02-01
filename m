From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package all supported versions
Date: Wed, 01 Feb 2023 14:00:04 +0000
Message-ID: <213943.c1412104513@nixpkgs.nixlore.dev>
In-Reply-To: <213943@nixpkgs.nixlore.dev>
References: <213943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213943#issuecomment-1412104513
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Top-level as:
```
k3s_1_23 = callPackage ../applications/networking/cluster/k3s/1_23 { };
k3s_1_24 = callPackage ../applications/networking/cluster/k3s/1_24 { };
k3s_1_25 = callPackage ../applications/networking/cluster/k3s/1_25 { };
k3s_1_26 = callPackage ../applications/networking/cluster/k3s/1_26 { };
k3s = k3s_1_26;
```
Each version in it's own folder because patches, update script, tests might differ between versions; and old versions will be deleted eventually and deleting one version shouldn't affect others.
Sharing mostly meta between versions (from k3s.meta).

Will this do?

Any **specific** idea on how the 'smooth' upgrade should happen? Or just having versions is enough for your use case?
