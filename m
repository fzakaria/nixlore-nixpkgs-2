From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run `julia` from within `vscode-fhs`
Date: Fri, 24 Feb 2023 06:01:32 +0000
Message-ID: <217919.c1442850650@nixpkgs.nixlore.dev>
In-Reply-To: <217919@nixpkgs.nixlore.dev>
References: <217919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217919#issuecomment-1442850650
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's caused by `LD_LIBRARY_PATH` set in the FHS env, forcing any binary loading these specific set of libraries instead of the ones they were linked to at build time. When the FHS env and the binary come from the same nixpkgs commit, this is not an issue, but if they are not, all sorts of bad things happen. This is not specific to julia.
