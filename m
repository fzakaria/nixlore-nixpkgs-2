From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: fix wrong localstatedir
Date: Tue, 23 Feb 2021 14:41:12 +0000
Message-ID: <114017.c784249714@nixpkgs.nixlore.dev>
In-Reply-To: <114017@nixpkgs.nixlore.dev>
References: <114017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114017#issuecomment-784249714
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I understand the state file is written to localstatedir/relative_statedir/qga.state, with some random suffix-extensions with
localstatedir=/var/run and relative_statedir = run see https://github.com/qemu/qemu/blob/master/qga/main.c#L50.
So either I change localestatedir to /var or I set relative_statedir to "". I'll patch against the first option and let you try it.
