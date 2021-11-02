From: "yqmmm" <yqmmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong /etc/fstab order due to toposort in fileSystems
Date: Tue, 02 Nov 2021 07:44:58 +0000
Message-ID: <144198.c957172135@nixpkgs.nixlore.dev>
In-Reply-To: <144198@nixpkgs.nixlore.dev>
References: <144198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144198#issuecomment-957172135
X-GitHub-Login: yqmmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, so the root cause is actually that `config.fileSystems`, a set in the nix expression language, is sorted by key, so "/mnt/merged" is before "/svr" and "/svw".

So the terrible hack is to rename them in a lexicographic order that I want...
