From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add withSystemd option
Date: Tue, 05 Apr 2022 15:32:58 +0000
Message-ID: <161005.c1088875865@nixpkgs.nixlore.dev>
In-Reply-To: <161005@nixpkgs.nixlore.dev>
References: <161005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161005#issuecomment-1088875865
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find this rather pointless TBH. 

We currently have 546 files in `pkgs` that reference `systemd`. We then have 4 files that reference `useSystemd`, 14 that reference `withSystemd`, 15 with `systemdSupport` and 9 with `enableSystemd` (separate note - we really should standardize on parameter naming) and of course it's a deeply embedded part of NixOS. 

So the only thing we gain by making this configurable is catering to the presumably tiny subset of users who are on a non-systemd distribution who is only using emacs and a no other package that pulls in systemd and who simply cannot stand the systemd binaries existing on their systems.

For the record, I don't think we should have taken the referenced patches either. It's not about being for or against systemd at all. There are some libraries that we will expect being present and that various pieces of software will build against. This is just one of them.

I'd argue that the vast majority of users simply don't care either way as long as emacs works. We shouldn't be adding flags unless there's a reasonable expectation that the non-default value will be actively used.
