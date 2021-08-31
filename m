From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdoptOpenJDK should build from source
Date: Tue, 31 Aug 2021 22:56:25 +0000
Message-ID: <136308.c909708301@nixpkgs.nixlore.dev>
In-Reply-To: <136308@nixpkgs.nixlore.dev>
References: <136308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136308#issuecomment-909708301
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point of the AdoptOpenJDK project is basically to provide prebuilt versions of OpenJDK, so I'd say that package is fine the way it is. We have an `openjdk` package that is built from source.

One thing to note is that building OpenJDK requires a bootstrap JDK. Traditionally this was created manually by a trusted maintainer, but we don't have enough interest to do this for all platforms (e.g. 32-bit ARM). Instead, we use AdoptOpenJDK as the bootstrap JDK on those platforms. It is not ideal to rely on third party binaries for bootstrapping, but it is the only currently practical way to support more obscure platforms.
