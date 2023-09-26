From: "artemislena" <artemislena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: use install for creating repo
Date: Tue, 26 Sep 2023 22:14:27 +0000
Message-ID: <222767.c1736377033@nixpkgs.nixlore.dev>
In-Reply-To: <222767@nixpkgs.nixlore.dev>
References: <222767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222767#issuecomment-1736377033
X-GitHub-Login: artemislena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

T.: I'm pretty sure Borg itself would *technically* support files w newlines in them? It's questionable whether anyone did use those, tho. I mean, we'd be fine w that being marked as a breaking change n the original PR (i.e. #222635) being merged instead.
Edit: Oh, tho the commits there were never updated w an appropriate `replaceStrings` call on the `cfg.path` in the `mkRepoTmpfilesRule` (sth like `replaceStrings [ "%" "\"" "'" ] [ "%%" "\\\"" "\\'" ]`)
