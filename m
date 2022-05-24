From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twisted: remove dropin.cache files
Date: Tue, 24 May 2022 17:54:12 +0000
Message-ID: <174239.c1136264005@nixpkgs.nixlore.dev>
In-Reply-To: <174239@nixpkgs.nixlore.dev>
References: <174239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174239#issuecomment-1136264005
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They can lead to conflicts in python3.withPackages environments.

nixpkgs' python environments are complex and I'm not sure I understand them completely, however if these dropin.cache files are removed, every application that tries to load Twisted plugins will have to re-discover them all at runtime (each time) and then emit a warning about how it cannot write out a new dropin.cache file.

It seems to me that, instead, the dropin.cache files should be merged into the resulting environment.

Maybe this means it's actually `withPackages` job to write the file in the first place, instead of the job of each individual Python package?
