From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.pytorch-pfn-extras
Date: Fri, 01 Sep 2023 17:59:05 +0000
Message-ID: <252741.c1703137568@nixpkgs.nixlore.dev>
In-Reply-To: <252741@nixpkgs.nixlore.dev>
References: <252741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252741#issuecomment-1703137568
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah this is a result of one of these rash, tree-wide protobuf upgrades. 

> What's puzzling to me is that there is not really any dependency on protobuf, hence I am not even sure where the version mismatch comes from and how I could avoid it.

protobuf is likely somewhere in the transitive closure of pytorch-pfn-extras dependencies

> There is also a newer version available as of now (v0.7.2 was released yesterday, current version on both 23.05 and unstable is v0.6.4).

good catch! we should upgrade
