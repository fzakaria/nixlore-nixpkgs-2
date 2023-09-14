From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libglvnd: 1.6.0 -> 1.7.0
Date: Thu, 14 Sep 2023 16:15:35 +0000
Message-ID: <255024.c1719755039@nixpkgs.nixlore.dev>
In-Reply-To: <255024@nixpkgs.nixlore.dev>
References: <255024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255024#issuecomment-1719755039
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why this derivation is marked as available for darwin, considering it is not supported and `libGL` has a specific behavior override for darwin.

In addition the meson build file explicitly says it isn't supported:
```meson
if host_machine.system() in ['darwin', 'windows']
  error('Host OS: @0@ is unsupported.'.format(host_machine.system()))
endif
```

EDIT: @matthewbauer you made the original commit that added support in 2018. It looks like any package that depends on glvnd on macos should be a bug.
