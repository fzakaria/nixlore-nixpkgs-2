From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Add `writeScript` function to shell package passthru
Date: Sun, 23 May 2021 11:37:15 +0000
Message-ID: <124080.c846548532@nixpkgs.nixlore.dev>
In-Reply-To: <124080@nixpkgs.nixlore.dev>
References: <124080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124080#issuecomment-846548532
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl Pushed a new version that does not include the shebang if `executable == false`. The non-executable Bash files are indeed mainly useful for things that are intended to be sourced into other files and do not make sense to execute on their own. I don't think there is any particular usecase for non-executable Bash files inside `/bin`.

There are many things that could be done here, just as injecting a self reference or doing the check with shellcheck, but I think it may be best to start simple.
