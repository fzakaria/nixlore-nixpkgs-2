From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Partial revert of #76542's strict hostname checks
Date: Tue, 28 Jul 2020 07:13:42 +0000
Message-ID: <94022.r456360388@nixpkgs.nixlore.dev>
In-Reply-To: <94022@nixpkgs.nixlore.dev>
References: <94022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94022#pullrequestreview-456360388
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really have an opinion on this.  **If** it's not rare to break the previous strict check in practice, this PR's approach sounds right.

Docs in Linux and POSIX don't seem clear, with `man hostname.5` just "recommending" it to be a single label.  I agree with this PR still "enforcing" that
```
fqdn = hostName + (optionalString (domain != null) ".${domain}");
```
