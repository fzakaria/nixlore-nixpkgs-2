From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Thu, 22 Jul 2021 18:42:19 +0000
Message-ID: <130380.c885147633@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-885147633
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium should be fixed on master (#131100). Please rebase. (build might fail or take 8+ hours tho. maybe don't rebase)

>I think this problem isn't specific to this desktop, you can try GNOME control center -> About

you are right. let's track the issue in https://github.com/NixOS/nixpkgs/issues/101221

For the OS version, i think i have an elegant solution that should work for any OS and upstream might accept a PR.

Use `PRETTY_NAME` to get short version and slice the string after `NAME` (assuming PRETTY_NAME starts with NAME). So it also works for OS where the name contains a whitespace. We should preserve their style.
