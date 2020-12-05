From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 1.23.0 -> 1.23.1
Date: Sat, 05 Dec 2020 22:19:53 +0000
Message-ID: <105850.c739423977@nixpkgs.nixlore.dev>
In-Reply-To: <105850@nixpkgs.nixlore.dev>
References: <105850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105850#issuecomment-739423977
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we should consider this an upstream regression.

This is important for two reasons:

* Installing to non-FHS package-specific prefixes for distros with immutable roots like NixOS. Those cannot use `/usr` and it is their responsibility to ensure systemd can find the service files.
* Installing to local path for development purposes. This is a compromise between running program from a build directory and running a program fully installed to system prefix. You will not want to write to your system prefix in that use case.

In either case you want to support overridable prefix so a project can be successfully installed as per https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/. Hardcoding the prefix means projects will no longer have reason (or a sensible way) to install the data relative to prexix (which will be `/usr` anyway on modern FHS distros) and it will force users wanting to use one of the aforementioned use cases to patch each project’s build system.
