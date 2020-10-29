From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] libguestfs: unmark broken
Date: Thu, 29 Oct 2020 18:42:38 +0000
Message-ID: <102077.c718947914@nixpkgs.nixlore.dev>
In-Reply-To: <102077@nixpkgs.nixlore.dev>
References: <102077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102077#issuecomment-718947914
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured it out:
```
  libguestfs-with-appliance = libguestfs.override { appliance = libguestfs-appliance; };
```
it overrides the base libguestfs derivation. So the meta isn't respected from libguestfs-appliance.

This also explains why we don't see `libguestfs-appliance` in hydra outputs.
