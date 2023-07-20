From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 9.3p1 -> 9.3p2
Date: Thu, 20 Jul 2023 23:45:37 +0000
Message-ID: <244402.c1644793150@nixpkgs.nixlore.dev>
In-Reply-To: <244402@nixpkgs.nixlore.dev>
References: <244402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244402#issuecomment-1644793150
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qualys advisories are always well worth a read and this one is no exception [CVE-2023-38408: Remote Code Execution in OpenSSH's forwarded ssh-agent](https://www.qualys.com/2023/07/19/cve-2023-38408/rce-openssh-forwarded-ssh-agent.txt). 

It's stelllar theoretical security research, of which its added value is proving that an iffy security choice (a remote `dlopen`) which seems unexploitable at face value _is_ in fact exploitable.

In a constructed environment only when the stars align, that is. It's not really about OpenSSH being vulnerable in a practical sense, it's a demonstration of novel exploitation primitives/chains. The authors themselves note:

> This last and extreme attack vector against ssh-agent also underlines the central point of this advisory: **many shared libraries are simply not safe to be loaded (and unloaded) in a security-sensitive program such as ssh-agent.**

As for impact:

> how badly _does_ this issue impact NixOS?

Not at all as far as I can tell, for the reasons you've already mentioned. The intended functionality of the PKCS#11 helper likely doesn't even work on NixOS as-is due to the allowlist.

> still, people do use nix and nixpkgs on non-NixOS systems.

While that is true, its' practical impact on is still hardly relevant. It relies on agent forwarding being enabled (which is a can of worms by itself, although not unheard of) but the authors also had to cherrypick three packages from Ubuntu's repository _which need to be present_ for this to be exploitable.
