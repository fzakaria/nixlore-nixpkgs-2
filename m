From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE's Mouse Settings Lost in unstable-small
Date: Tue, 14 Sep 2021 10:36:53 +0000
Message-ID: <132890.c919029123@nixpkgs.nixlore.dev>
In-Reply-To: <132890@nixpkgs.nixlore.dev>
References: <132890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132890#issuecomment-919029123
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@L-as 
> Bisecting to find the commit that caused it is likely a good idea if you want this to be fixed.

I just ran a bisect. The issue first appears in around https://github.com/NixOS/nixpkgs/compare/0a9174fd4b948b9db5b1e103825565c9e5f0c726...c4c5c49fa64b7f4a19d1f2141cdac88cd15063da when upgrading KDE-related packages.
The first commit in that range 3198bfe23b2535ad7cd3d8078dc72d03f724560a make the default KDE environment failed to build. When it build again in c4c5c49fa64b7f4a19d1f2141cdac88cd15063da, the issue already exists.
