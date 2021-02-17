From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hdfview: 2.14 -> 3.1.2
Date: Wed, 17 Feb 2021 00:22:05 +0000
Message-ID: <113349.c780204214@nixpkgs.nixlore.dev>
In-Reply-To: <113349@nixpkgs.nixlore.dev>
References: <113349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113349#issuecomment-780204214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * hdfview was the only package depending on hdf_java. Remove it?

It is hdfview specific so I think it should be safe to remove. We can always revert the removal if it is still needed.

> Enable hdf4/hdf5's javaSupport by default?

Is that something you want by default and is used in your daily workflow then yes. If not I think we can leave it disabled because java blows up the dependency chain quite a bit.

Edit: if hdfview enables java support by default then we could enable it but there are a few other packages that use it. I think we can leave it disabled if does not break those other packages.
