From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: fix commit hash fetch for version string
Date: Fri, 11 Feb 2022 20:40:02 +0000
Message-ID: <159279.c1036603305@nixpkgs.nixlore.dev>
In-Reply-To: <159279@nixpkgs.nixlore.dev>
References: <159279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159279#issuecomment-1036603305
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andresilva I actually don't think this is the best solution. There are reproducibility [issues](https://github.com/NixOS/nixpkgs/issues/8567) with leaving the `.git` directory in the store.

Another (IMHO clenaer option), is to have the `fakeGit` just return the `version` we have in the package.
