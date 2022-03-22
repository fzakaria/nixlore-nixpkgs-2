From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: don't delegate permissions to source's parent
Date: Tue, 22 Mar 2022 18:18:30 +0000
Message-ID: <165204.c1075471647@nixpkgs.nixlore.dev>
In-Reply-To: <165204@nixpkgs.nixlore.dev>
References: <165204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165204#issuecomment-1075471647
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the problem is primarily with the unallow command. It will call `zfs unallow .` even if the source exists. In addition, if for some reason the source doesn't exist, there is no reason to delegate permissions to the source's parent.
